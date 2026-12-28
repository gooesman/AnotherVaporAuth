import 'dart:convert';

import 'package:ava/src/core/models/market_history.dart';
import 'package:ava/src/core/models/session_data.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/protocol/market_activity.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'the seller and buyer each see their own wallet amount and currency',
    () {
      const bothSides = {
        'received_amount': '700',
        'received_currencyid': '2023',
        'paid_amount': '99',
        'paid_fee': '11',
        'added_tax': '3',
        'currencyid': 1,
      };
      final sold = MarketHistoryEntry.fromJson({
        'event_type': '3',
        'time_event': 1796400343817,
        'purchase': bothSides,
        'description': {'market_name': '贴纸', 'market_hash_name': 'Sticker'},
      });
      expect(sold.name, '贴纸');
      expect(sold.time!.millisecondsSinceEpoch, 1796400343817);
      expect(
        (sold.kind, sold.amount, sold.currency),
        (MarketHistoryKind.sold, 700, 23),
      );
      final bought = MarketHistoryEntry.fromJson({
        'event_type': 4,
        'time_event': '1796400343',
        'purchase': bothSides,
      });
      expect(bought.time!.millisecondsSinceEpoch, 1796400343000);
      expect(
        (bought.kind, bought.amount, bought.currency),
        (MarketHistoryKind.bought, 113, 1),
      );
    },
  );

  test('listing events and unknown events are not wallet changes', () {
    for (final (type, kind) in [
      (1, MarketHistoryKind.listed),
      (2, MarketHistoryKind.removed),
      (99, MarketHistoryKind.other),
    ]) {
      final row = MarketHistoryEntry.fromJson({
        'event_type': type,
        'description': {'market_name': ' ', 'name': 'Case'},
        'purchase': {'received_amount': '10', 'received_currencyid': 2001},
      });
      expect(row.name, 'Case');
      expect(row.kind, kind);
      expect(row.amount, isNull);
      expect(row.time, isNull);
    }
  });

  test('incomplete transactions never assume a price or default currency', () {
    final bought = MarketHistoryEntry.fromJson({
      'event_type': 4,
      'purchase': {
        'paid_amount': 100,
        'paid_fee': 'invalid',
        'currencyid': 2000,
      },
    });
    expect(bought.amount, isNull);
    expect(bought.currency, isNull);
    final sold = MarketHistoryEntry.fromJson({
      'event_type': 3,
      'purchase': {'received_amount': '-1', 'currencyid': 2001},
    });
    expect(sold.amount, isNull);
    expect(sold.currency, isNull);
  });

  test('an empty page stops pagination even when Steam reports more', () {
    final empty = MarketHistoryPage.fromJson({
      'eResult': 1,
      'rgItems': [],
      'cTotal': 200,
    }, 50);
    expect(empty.entries, isEmpty);
    expect(empty.hasMore, isFalse);
    final page = MarketHistoryPage.fromJson({
      'eResult': '1',
      'rgEvents': [
        <String, dynamic>{'event_type': 1},
      ],
      'bMore': 1,
    }, 0);
    expect(page.total, isNull);
    expect(page.hasMore, isTrue);
  });

  test('invalid history is not interpreted as an empty history', () {
    for (final data in [
      {'eResult': 1},
      {'rgItems': []},
      {
        'eResult': 1,
        'rgItems': [null],
      },
      {'eResult': 1, 'rgItems': [], 'cTotal': -1},
    ]) {
      expect(() => MarketHistoryPage.fromJson(data, 0), throwsFormatException);
    }
  });

  test('history requests are bound to the selected account and page', () async {
    final requests = <RequestOptions>[];
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) {
            requests.add(r);
            h.resolve(
              Response<String>(
                requestOptions: r,
                statusCode: 200,
                data: jsonEncode({
                  'data': {
                    'eResult': [1, 21, 84][requests.length - 1],
                    'rgItems': [],
                    'cTotal': 0,
                  },
                }),
              ),
            );
          },
        ),
      );
    final client = MarketClient(SteamApiClient(dio: dio));
    final account = SteamGuardAccount(
      session: SessionData(steamId: 123, accessToken: 'test-access'),
    );
    await expectLater(client.marketHistory(account, -1), throwsArgumentError);
    expect(requests, isEmpty);
    final page = await client.marketHistory(account, 100);
    expect(page.hasMore, isFalse);
    final request = requests.single;
    expect(request.uri.host, 'steamcommunity.com');
    expect(
      request.headers['Cookie'],
      contains('steamLoginSecure=123||test-access'),
    );
    expect(
      request.headers['Referer'],
      'https://steamcommunity.com/market/history',
    );
    expect(request.uri.query, isNot(contains('test-access')));
    expect(jsonDecode(request.queryParameters['qp']), [100, 50]);
    await expectLater(
      client.marketHistory(account, 0),
      throwsA(isA<CommunityAuthException>()),
    );
    await expectLater(
      client.marketHistory(account, 0),
      throwsA(
        isA<SteamApiException>().having((e) => e.eresult, 'rate limit', 84),
      ),
    );
    expect(requests, hasLength(3));
  });
}
