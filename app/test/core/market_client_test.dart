import 'dart:convert';

import 'package:ava/src/core/models/session_data.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/models/steam_item.dart';
import 'package:ava/src/core/protocol/community_session.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';

/// Community POST that always throws the stale-session exception the status
/// gate raises for a 302/401 reply.
class _AuthThrowingApi extends SteamApiClient {
  @override
  Future<Map<String, dynamic>> communityPostJson(
    String path,
    Map<String, dynamic> form, {
    Map<String, String>? cookies,
    String? referer,
  }) async {
    throw CommunityAuthException(302, path);
  }
}

Map<String, dynamic> _listing(String id) => {
  'listingid': id,
  'active': 1,
  'price': 115,
  'fee': 15,
  'asset': {'appid': 730, 'contextid': '2', 'id': id, 'name': 'Test item $id'},
};

Map<String, dynamic> _row(String id, {int? status = 1}) => {
  'listing': {
    'listingid': id,
    'active': status == 1,
    'status': ?status,
    'time_created': 1795989676,
    if (status == 19) 'time_finish_hold': 1900000000,
    'asset': {'appid': 730, 'contextid': '2', 'id': '9$id', 'amount': '1'},
    'currencyid': '2001',
    'price': '71',
    'original_price_per_unit': '71',
    'fee': '10',
    'steam_fee': '3',
    'publisher_fee': '7',
  },
  'description': {
    'appid': 730,
    'name': 'Test item $id',
    'market_hash_name': 'Item $id',
    'icon_url': 'icon$id',
  },
};

Map<String, dynamic> _page(List<Object?> rows, {int? total}) => {
  'eResult': 1,
  'rgItems': rows,
  'cTotal': total ?? rows.length,
};

String _listingHtml(
  Map<String, Map<String, dynamic>> pages, {
  bool loggedIn = true,
  String steamId = '76561198000000123',
  String? summary,
}) {
  final data = jsonEncode({
    'UserConfig': {'logged_in': loggedIn, 'steamid': steamId},
    'renderContext': {
      'queryData': jsonEncode({
        'queries': [
          for (final entry in pages.entries)
            {
              'queryKey': [
                'listings',
                {'category': entry.key, 'bGetAllData': entry.key != summary},
                0,
                50,
              ],
              'state': {'status': 'success', 'data': entry.value},
            },
        ],
      }),
    },
  });
  return '<script id="valve-ssr-data" type="application/json">$data</script>';
}

MarketClient _listingsClient(
  Map<(String, int), Map<String, dynamic>> pages, {
  List<RequestOptions>? requests,
  String html = '<html></html>',
  int? retryAfter,
}) {
  final dio = Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) {
          requests?.add(r);
          if (r.uri.path == '/market/activelistings') {
            h.resolve(
              Response<String>(
                requestOptions: r,
                statusCode: retryAfter == null ? 200 : 429,
                headers: Headers.fromMap({
                  if (retryAfter != null) 'retry-after': ['$retryAfter'],
                }),
                data: html,
              ),
            );
            return;
          }
          final qp = jsonDecode(r.queryParameters['qp']);
          final page = pages[(qp[2]['category'], qp[0])] ?? _page([]);
          h.resolve(
            Response<String>(
              requestOptions: r,
              statusCode: 200,
              data: jsonEncode({'data': page}),
            ),
          );
        },
      ),
    );
  return MarketClient(SteamApiClient(dio: dio), listingInterval: Duration.zero);
}

SteamGuardAccount _account() => SteamGuardAccount(
  identitySecret: 'YQ==',
  session: SessionData(
    steamId: 76561198000000123,
    accessToken: 'tok',
    refreshToken: 'r',
  ),
);

void main() {
  test('repricing posts once in the original currency and checks both Steam results', () async {
    final requests = <RequestOptions>[];
    final data = <String, dynamic>{'eResult': 1, 'eUpdateResult': 1};
    final dio = Dio()..interceptors.add(InterceptorsWrapper(onRequest: (r, h) {
      requests.add(r);
      h.resolve(Response<String>(requestOptions: r, statusCode: 200, data: jsonEncode({'data': data})));
    }));
    final market = MarketClient(SteamApiClient(dio: dio));
    final listing = MarketListing.fromJson({
      ..._listing('123'), 'currencyid': 2023, 'original_price_per_unit': '250',
      'converted_currencyid': 2001, 'converted_price': 35, 'converted_fee': 4,
    });
    Future<ListingPriceResult> change() => market.reprice(_account(), listing, 275);
    expect(await change(), ListingPriceResult.updated);
    final r = requests.single;
    expect(r.uri.toString(), 'https://steamcommunity.com/market/actions');
    expect(r.method, 'POST');
    expect(r.followRedirects, isFalse);
    expect(r.contentType, Headers.jsonContentType);
    expect(r.headers['x-valve-request-type'], 'mutationAction');
    expect(r.headers['Cookie'], contains('steamLoginSecure='));
    expect(r.data, {'m': 'UpdateSellListingPrice', 'mp': ['123', 275, 2023]});
    data.addAll({'bRequiresConfirmation': true, 'eConfirmationMethod': 2});
    expect(await change(), ListingPriceResult.confirmMobile);
    data['eConfirmationMethod'] = 1;
    expect(await change(), ListingPriceResult.confirmEmail);
    data['eUpdateResult'] = 84;
    expect(await change(), ListingPriceResult.cooldown);
    data.remove('eUpdateResult');
    expect(await change(), ListingPriceResult.unconfirmed);
    data.addAll({'eResult': 2, 'eUpdateResult': 1});
    expect(await change(), ListingPriceResult.unconfirmed);
    expect(requests.length, 6);
  });

  test('incomplete or held listings cannot submit a price, nor can unchanged amounts', () async {
    final market = MarketClient(_AuthThrowingApi());
    final raw = {..._listing('123'), 'currencyid': 2023};
    for (final listing in [
      MarketListing.fromJson(raw, state: MarketListingState.onHold),
      MarketListing.fromJson({...raw, 'currencyid': null}),
      MarketListing.fromJson({...raw, 'asset': {'amount': '10'}}),
    ]) {
      expect(listing.canReprice, isFalse);
      await expectLater(market.reprice(_account(), listing, 110), throwsArgumentError);
    }
    for (final price in [0, -1, 115, 0x80000000]) {
      await expectLater(market.reprice(_account(), MarketListing.fromJson(raw), price), throwsArgumentError);
    }
  });

  group('MarketClient.isCancelSuccess', () {
    test(
      'bare/empty body (Steam\'s normal removelisting reply) is success',
      () {
        expect(MarketClient.isCancelSuccess(const {}), isTrue);
      },
    );

    test('explicit success:true is success', () {
      expect(MarketClient.isCancelSuccess(const {'success': true}), isTrue);
    });

    test('explicit success:false is a failure', () {
      expect(MarketClient.isCancelSuccess(const {'success': false}), isFalse);
    });

    test('success:false with a message is still a failure', () {
      expect(MarketClient.isCancelSuccess({'message': 'Unable to remove'}), isFalse);
      expect(
        MarketClient.isCancelSuccess(const {
          'success': false,
          'message': 'You already sold this',
        }),
        isFalse,
      );
    });

    test('needauth marker is a failure even without success:false', () {
      expect(MarketClient.isCancelSuccess(const {'needauth': true}), isFalse);
    });

    test('needsauth (alternate key) marker is a failure', () {
      expect(MarketClient.isCancelSuccess(const {'needsauth': true}), isFalse);
    });

    test('needauth wins even if success is truthy', () {
      expect(
        MarketClient.isCancelSuccess(const {'success': true, 'needauth': true}),
        isFalse,
      );
    });

    test('a non-boolean success value does not count as success', () {
      expect(MarketClient.isCancelSuccess(const {'success': 1}), isFalse);
    });
  });

  group('MarketClient.cancel', () {
    test('a stale-session throw yields false, never a fake success', () async {
      // Before the status gate a 302/401 empty body decoded to {} and
      // isCancelSuccess({}) reported "Listing cancelled." while nothing
      // happened; the throw must land in cancel's catch-all as false.
      final client = MarketClient(_AuthThrowingApi());
      expect(await client.cancel(_account(), '123456789'), isFalse);
    });
  });

  group('MarketClient.myListings', () {
    test(
      'buyer total includes fees and original listing currency is retained',
      () {
        final listing = MarketListing.fromJson({
          ..._listing('1'),
          'price': 100,
          'fee': 15,
          'currencyid': '2023',
        });
        expect(listing.buyerPrice, 115);
        expect(listing.sellerReceives, 100);
        expect(listing.currency, 23);
        expect(listing.priceAvailable, isTrue);
      },
    );

    test('converted price, fee and currency are used together', () {
      final listing = MarketListing.fromJson({
        ..._listing('1'),
        'price': 1000,
        'fee': 150,
        'currencyid': '2023',
        'converted_price': 140,
        'converted_fee': 21,
        'converted_currencyid': '2001',
      });
      expect(listing.buyerPrice, 161);
      expect(listing.sellerReceives, 140);
      expect(listing.currency, 1);
    });

    test(
      'partial conversion cannot combine prices from different currencies',
      () {
        final listing = MarketListing.fromJson({
          ..._listing('1'),
          'price': 1000,
          'fee': 150,
          'currencyid': '2023',
          'converted_price': 140,
          'converted_currencyid': '2001',
        });
        expect(listing.buyerPrice, 1150);
        expect(listing.currency, 23);
      },
    );

    test(
      'missing held price and currency do not become an available zero price',
      () {
        final listing = MarketListing.fromJson({
          'listingid': '1',
          'active': 0,
          'asset': {'appid': 730},
        }, state: MarketListingState.onHold);
        expect(listing.priceAvailable, isFalse);
        expect(listing.currency, isNull);
      },
    );

    test('a complete market page needs no further requests', () async {
      final requests = <RequestOptions>[];
      final html = _listingHtml({
        'active': _page([_row('1')]),
        'onhold': _page([_row('2', status: 19)]),
        'pendingconfirmation': _page([_row('3', status: 17)]),
      });
      final client = _listingsClient({}, html: html, requests: requests);
      final rows = await client.myListings(_account());
      expect(
        rows.map((row) => row.listingId),
        unorderedEquals(['1', '2', '3']),
      );
      final r = requests.single;
      expect(r.method, 'GET');
      expect(r.uri.host, 'steamcommunity.com');
      expect(r.uri.path, '/market/activelistings');
      expect(r.uri.queryParameters, {'l': 'english'});
      expect(
        r.headers['Cookie'],
        contains('steamLoginSecure=76561198000000123||tok'),
      );
    });

    test('continues from actual page length and replaces summaries', () async {
      final requests = <RequestOptions>[];
      final html = _listingHtml({
        'active': _page([_row('1')], total: 2),
        'onhold': _page([]),
        'pendingconfirmation': _page([]),
      }, summary: 'pendingconfirmation');
      final client = _listingsClient(
        {
          ('active', 1): _page([_row('2')], total: 2),
          ('pendingconfirmation', 0): _page([_row('3', status: 17)]),
        },
        html: html,
        requests: requests,
      );
      final rows = await client.myListings(_account());
      expect(
        rows.map((row) => row.listingId),
        unorderedEquals(['1', '2', '3']),
      );
      expect(requests.skip(1).map((r) => jsonDecode(r.queryParameters['qp'])), [
        [
          1,
          100,
          {'category': 'active', 'bGetAllData': true},
        ],
        [
          0,
          100,
          {'category': 'pendingconfirmation', 'bGetAllData': true},
        ],
      ]);
    });

    test('rejects signed-out and mismatched pages before querying', () async {
      for (final html in [
        _listingHtml({}, loggedIn: false),
        _listingHtml({}, steamId: '76561198000000124'),
      ]) {
        final requests = <RequestOptions>[];
        final client = _listingsClient({}, html: html, requests: requests);
        await expectLater(
          client.myListings(_account()),
          throwsA(isA<CommunityAuthException>()),
        );
        expect(requests, hasLength(1));
      }
    });

    test('HTTP 429 on the market page retains the server delay', () async {
      final requests = <RequestOptions>[];
      final client = _listingsClient({}, retryAfter: 23, requests: requests);
      await expectLater(
        client.myListings(_account()),
        throwsA(
          isA<ListingsRateLimit>()
              .having((e) => e.retryAfter, 'wait', const Duration(seconds: 23))
              .having((e) => e.completed, 'completed', isEmpty),
        ),
      );
      expect(requests, hasLength(1));
    });

    test('rate limited page data stops missing category requests', () async {
      final requests = <RequestOptions>[];
      final html = _listingHtml({
        'active': {'eResult': 84},
        'onhold': _page([_row('2', status: 19)]),
      });
      final client = _listingsClient({}, html: html, requests: requests);
      await expectLater(
        client.myListings(_account()),
        throwsA(
          isA<ListingsRateLimit>()
              .having((e) => e.completed, 'complete', {MarketListingState.onHold})
              .having((e) => e.partial.single.listingId, 'held row', '2'),
        ),
      );
      expect(requests, hasLength(1));
    });

    test('a truncated market page is not an empty listing result', () async {
      final requests = <RequestOptions>[];
      final html = _listingHtml({'active': _page([])}).split('</script>').first;
      final client = _listingsClient({}, html: html, requests: requests);
      await expectLater(client.myListings(_account()), throwsFormatException);
      expect(requests, hasLength(1));
    });

    test(
      'throttling keeps empty categories and partially loaded rows',
      () async {
        final requests = <RequestOptions>[];
        final html = _listingHtml({
          'active': _page([]),
          'onhold': _page([_row('4', status: 19)], total: 2),
        });
        final client = _listingsClient(
          {
            ('onhold', 1): {'eResult': 84},
          },
          html: html,
          requests: requests,
        );
        await expectLater(
          client.myListings(_account()),
          throwsA(
            isA<ListingsRateLimit>()
                .having((e) => e.completed, 'completed', {
                  MarketListingState.active,
                })
                .having((e) => e.partial.single.listingId, 'held row', '4'),
          ),
        );
        expect(requests, hasLength(2));
      },
    );

    test('queries all three categories on a page without SSR data', () async {
      final requests = <RequestOptions>[];
      final client = _listingsClient({}, requests: requests);
      expect(await client.myListings(_account()), isEmpty);
      expect(requests.first.uri.path, '/market/activelistings');
      final actions = requests.skip(1);
      expect(actions, hasLength(3));
      for (final r in actions) {
        expect(r.method, 'GET');
        expect(r.uri.host, 'steamcommunity.com');
        expect(r.uri.path, '/market/actions');
        expect(r.queryParameters['q'], 'QueryMyListings');
        expect(r.headers['x-valve-request-type'], 'queryAction');
        expect(
          r.headers['Referer'],
          'https://steamcommunity.com/market/activelistings',
        );
        expect(
          r.headers['Cookie'],
          contains('steamLoginSecure=76561198000000123||tok'),
        );
        expect(r.uri.query, isNot(contains('tok')));
      }
      expect(
        actions.map((r) => jsonDecode(r.queryParameters['qp'])),
        unorderedEquals([
          for (final category in ['active', 'onhold', 'pendingconfirmation'])
            [
              0,
              100,
              {'category': category, 'bGetAllData': true},
            ],
        ]),
      );
    });

    test('clamps the requested page size for each category', () async {
      for (final (count, expected) in [(0, 1), (101, 100)]) {
        final requests = <RequestOptions>[];
        final client = _listingsClient({}, requests: requests);
        await client.myListings(_account(), count: count);
        expect(requests, hasLength(4));
        for (final r in requests.skip(1)) {
          expect(jsonDecode(r.queryParameters['qp'])[1], expected);
        }
      }
    });

    test('keeps active, inactive, held and pending records', () async {
      final client = _listingsClient({
        ('active', 0): _page([_row('1'), _row('4', status: null)]),
        ('onhold', 0): _page([_row('2', status: 19)]),
        ('pendingconfirmation', 0): _page([_row('3', status: 17)]),
      });
      final rows = await client.myListings(_account());
      expect(
        {for (final row in rows) row.listingId: row.state},
        {
          '1': MarketListingState.active,
          '4': MarketListingState.inactive,
          '2': MarketListingState.onHold,
          '3': MarketListingState.pendingConfirmation,
        },
      );
      expect(rows.singleWhere((r) => r.listingId == '2').holdUntil, 1900000000);
    });

    test(
      'a status change in the active page prevents unsafe repricing',
      () async {
        final client = _listingsClient({
          ('active', 0): _page([_row('1', status: 19), _row('2', status: 17)]),
        });
        final rows = await client.myListings(_account());
        expect(rows.map((row) => row.state), [
          MarketListingState.onHold,
          MarketListingState.pendingConfirmation,
        ]);
        expect(rows.any((row) => row.canReprice), isFalse);
      },
    );

    test(
      'joins each listing to its own description and original price',
      () async {
        final client = _listingsClient({
          ('active', 0): _page([_row('1000'), _row('1002')]),
        });
        final rows = await client.myListings(_account());
        expect(rows.map((r) => r.name), ['Test item 1000', 'Test item 1002']);
        final first = rows.first;
        expect(first.appid, 730);
        expect(first.marketHashName, 'Item 1000');
        expect(first.iconUrl, endsWith('/icon1000'));
        expect(first.createdAt, 1795989676);
        expect(first.buyerPrice, 81);
        expect(first.sellerReceives, 71);
        expect(first.originalUnitPrice, 71);
        expect(first.listingCurrencyId, 2001);
        expect(first.currency, 1);
      },
    );

    test(
      'adds Steam and publisher fees when the total fee is absent',
      () async {
        final row = _row('1000');
        row['listing'].remove('fee');
        final client = _listingsClient({
          ('active', 0): _page([row]),
        });
        final listing = (await client.myListings(_account())).single;
        expect(listing.priceAvailable, isTrue);
        expect(listing.fee, 10);
        expect(listing.buyerPrice, 81);
        expect(listing.sellerReceives, 71);
      },
    );

    test('pending overrides held and held overrides active by ID', () async {
      final client = _listingsClient({
        ('active', 0): _page([_row('1'), _row('2')]),
        ('onhold', 0): _page([_row('1', status: 19), _row('2', status: 19)]),
        ('pendingconfirmation', 0): _page([_row('2', status: 17)]),
      });
      final rows = await client.myListings(_account());
      expect(rows, hasLength(2));
      expect(
        {for (final row in rows) row.listingId: row.state},
        {
          '1': MarketListingState.onHold,
          '2': MarketListingState.pendingConfirmation,
        },
      );
    });

    test('paginates each category by its own returned row count', () async {
      final requests = <RequestOptions>[];
      final client = _listingsClient({
        ('active', 0): _page([_row('1'), _row('2')], total: 3),
        ('active', 2): _page([_row('3')], total: 3),
        ('onhold', 0): _page([_row('4', status: 19)], total: 2),
        ('onhold', 1): _page([_row('5', status: 19)], total: 2),
        ('pendingconfirmation', 0): _page([_row('6', status: 17)], total: 2),
        ('pendingconfirmation', 1): _page([_row('7', status: 17)], total: 2),
      }, requests: requests);
      final rows = await client.myListings(_account(), count: 50);
      expect(
        rows.map((r) => r.listingId),
        unorderedEquals(['1', '2', '3', '4', '5', '6', '7']),
      );
      final pages = requests.skip(1).map((r) {
        final qp = jsonDecode(r.queryParameters['qp']);
        return (qp[2]['category'], qp[0]);
      }).toList();
      expect(pages, [
        ('active', 0),
        ('active', 2),
        ('onhold', 0),
        ('onhold', 1),
        ('pendingconfirmation', 0),
        ('pendingconfirmation', 1),
      ]);
    });

    test('reads legacy action pages with rgListings and bMore', () async {
      for (final hasTotal in [true, false]) {
        final client = _listingsClient({
          for (final start in [0, 1])
            ('active', start): {
              'eResult': 1,
              'rgListings': [_row('${start + 1}')],
              if (hasTotal) 'cTotalListings': 2,
              'bMore': start == 0,
            },
        });
        final result = await client.myListings(_account(), count: 1);
        expect(result.map((l) => l.listingId), ['1', '2']);
      }
    });

    test('repeated intermediate and final pages fail immediately', () async {
      for (final total in [5, 2]) {
        final requests = <RequestOptions>[];
        final page = _page([_row('1')], total: total);
        final client = _listingsClient({
          ('active', 0): page,
          ('active', 1): page,
        }, requests: requests);
        await expectLater(
          client.myListings(_account(), count: 1),
          throwsFormatException,
        );
        expect(requests, hasLength(3));
      }
    });

    test('an empty later page before the advertised total fails', () async {
      final client = _listingsClient({
        ('onhold', 0): _page([_row('2', status: 19)], total: 2),
        ('onhold', 1): _page([], total: 2),
      });
      await expectLater(client.myListings(_account()), throwsFormatException);
    });

    test(
      'partly overlapping final pages fail the unique count check',
      () async {
        final client = _listingsClient({
          ('active', 0): _page([_row('1'), _row('2')], total: 4),
          ('active', 2): _page([_row('2'), _row('3')], total: 4),
        });
        await expectLater(
          client.myListings(_account(), count: 2),
          throwsFormatException,
        );
      },
    );

    test('a missing access token stops before the first request', () async {
      final requests = <RequestOptions>[];
      final client = _listingsClient({}, requests: requests);
      await expectLater(
        client.myListings(_account()..session.accessToken = null),
        throwsA(isA<MissingAccessTokenException>()),
      );
      expect(requests, isEmpty);
    });

    test('an expired session requests reauthentication', () async {
      final requests = <RequestOptions>[];
      final client = _listingsClient({
        ('active', 0): {'eResult': 21, 'rgItems': [], 'cTotal': 0},
      }, requests: requests);
      await expectLater(
        client.myListings(_account()),
        throwsA(isA<CommunityAuthException>()),
      );
      expect(requests, hasLength(2));
    });

    test(
      'throttling keeps completed categories read-only and stops the queue',
      () async {
        final requests = <RequestOptions>[];
        final client = _listingsClient({
          ('active', 0): _page([_row('1')]),
          ('onhold', 0): {'eResult': 84, 'rgItems': [], 'cTotal': 0},
        }, requests: requests);
        await expectLater(
          client.myListings(_account()),
          throwsA(
            isA<ListingsRateLimit>()
                .having((e) => e.eresult, 'rate limit', 84)
                .having((e) => e.partial.single.listingId, 'active row', '1'),
          ),
        );
        expect(requests, hasLength(3));
      },
    );

    test('soft failures and malformed pages cannot look empty', () async {
      for (final data in [
        {'eResult': 2, 'rgItems': [], 'cTotal': 0},
        {'eResult': 1},
        {'eResult': 1, 'cTotal': 2},
        {'eResult': 1, 'rgItems': {}, 'cTotal': 0},
        _page([], total: -1),
        _page([null]),
        _page([
          {'listing': {}},
        ]),
        _page([_row('bad-id')]),
        _page([_row('1'), _row('1')]),
      ]) {
        final client = _listingsClient({('active', 0): data});
        await expectLater(
          client.myListings(_account()),
          throwsFormatException,
          reason: '$data',
        );
      }
    });

    test('an explicit zero total also permits an omitted rgItems', () async {
      final client = _listingsClient({
        ('active', 0): {'eResult': 1, 'cTotal': 0},
      });
      expect(await client.myListings(_account()), isEmpty);
    });
  });
}
