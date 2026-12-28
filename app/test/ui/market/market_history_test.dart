import 'dart:async';
import 'dart:convert';

import 'package:ava/l10n/app_localizations.dart';
import 'package:ava/src/app/providers.dart';
import 'package:ava/src/app/theme.dart';
import 'package:ava/src/core/models/session_data.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/account_store.dart';
import 'package:ava/src/services/auto_login.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:ava/src/services/storage_provider.dart';
import 'package:ava/src/ui/market/item_market_actions.dart';
import 'package:ava/src/ui/market/market_orders.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Controller extends AppController {
  int saves = 0;
  @override
  Future<bool> persistSession(SteamGuardAccount account) async {
    saves++;
    return true;
  }

  @override
  Future<AppData> build() async => AppData(
    store: AccountStore(MemoryStorageProvider()),
    accounts: const [],
    locked: false,
  );
}

class _AutoLogin extends AutoLogin {
  _AutoLogin(super.api);

  @override
  Future<AutoLoginOutcome> ensureSession(SteamGuardAccount account) async {
    account.session.accessToken = 'renewed';
    return AutoLoginOutcome.ok;
  }
}

const _sale = {
  'event_type': 3,
  'time_event': 1796400343817,
  'description': {'market_name': 'Foil sticker'},
  'purchase': {'received_amount': '58', 'received_currencyid': '2001'},
};

const _purchase = {
  'event_type': 4,
  'time_event': 1796396616833,
  'description': {'market_name': 'Golden Tree'},
  'purchase': {
    'paid_amount': '6',
    'paid_fee': '2',
    'added_tax': '0',
    'currencyid': '2001',
  },
};

Future<(AppLocalizations, List<RequestOptions>)> _openHistory(
  WidgetTester tester,
  double width,
  TargetPlatform platform, {
  bool failFirst = false,
  Completer<void>? pendingRefresh,
}) async {
  tester.view.physicalSize = Size(width, 740);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final requests = <RequestOptions>[];
  final opened = <Uri>[];
  final dio = Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) async {
          requests.add(r);
          if (requests.length > 1 && pendingRefresh != null) {
            await pendingRefresh.future;
          }
          final failed = failFirst && requests.length == 1;
          final start = jsonDecode(r.queryParameters['qp'])[0];
          h.resolve(
            Response<String>(
              requestOptions: r,
              statusCode: 200,
              data: jsonEncode({
                'data': {
                  'eResult': failed ? 2 : 1,
                  'cTotal': 2,
                  'rgItems': [if (!failed) start == 0 ? _sale : _purchase],
                },
              }),
            ),
          );
        },
      ),
    );
  final api = SteamApiClient(dio: dio);
  final controller = _Controller();
  addTearDown(() {
    expect(opened, isEmpty);
    expect(controller.saves, failFirst ? 1 : 0);
    for (final request in requests) {
      expect(
        request.headers['Cookie'],
        contains(failFirst ? 'renewed' : 'synthetic'),
      );
      expect(request.method, 'GET');
      expect(request.uri.path, '/market/actions');
      expect(request.queryParameters['q'], 'QueryMyHistory');
      expect(request.headers['x-valve-request-type'], 'queryAction');
    }
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appControllerProvider.overrideWith(() => controller),
        apiClientProvider.overrideWithValue(api),
        autoLoginProvider.overrideWithValue(_AutoLogin(api)),
        marketClientProvider.overrideWithValue(MarketClient(api)),
        itemMarketLauncherProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
      child: MaterialApp(
        theme: buildAvaTheme(
          AvaThemeVariant.light,
        ).copyWith(platform: platform),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          appBar: AppBar(
            actions: [
              MarketOrdersMenu(
                account: SteamGuardAccount(
                  accountName: 'Tester',
                  session: SessionData(
                    steamId: 123,
                    accessToken: failFirst ? null : 'synthetic',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  final menu = find.byType(MarketOrdersMenu);
  final l = AppLocalizations.of(tester.element(menu));
  await tester.tap(menu);
  await tester.pumpAndSettle();
  expect(requests, isEmpty);
  await tester.tap(find.text(l.marketTransactions));
  await tester.pumpAndSettle();
  expect(opened, isEmpty);
  expect(jsonDecode(requests.single.queryParameters['qp']), [0, 50]);
  return (l, requests);
}

void main() {
  for (final (width, platform) in const [
    (360.0, TargetPlatform.android),
    (1120.0, TargetPlatform.windows),
  ]) {
    group('Market history at $width', () {
      testWidgets('loads one page per selection using the actual row count', (
        tester,
      ) async {
        final (l, requests) = await _openHistory(tester, width, platform);
        expect(find.text(l.marketHistorySold), findsOneWidget);
        final name = tester.getRect(find.text('Foil sticker'));
        final amount = tester.getRect(find.text('+USD 0.58'));
        if (width == 360) {
          expect(amount.top, greaterThan(name.bottom));
        } else {
          expect(amount.left, greaterThan(name.right));
        }
        expect(find.text('Golden Tree'), findsNothing);
        final next = find.byKey(const ValueKey('market-history-next'));
        await tester.tap(next);
        await tester.pumpAndSettle();
        expect(requests, hasLength(2));
        expect(jsonDecode(requests.last.queryParameters['qp']), [1, 50]);
        expect(find.text('Foil sticker'), findsNothing);
        expect(find.text('Golden Tree'), findsOneWidget);
        expect(find.text(l.marketHistoryBought), findsOneWidget);
        expect(find.text('−USD 0.08'), findsOneWidget);
        expect(tester.widget<IconButton>(next).onPressed, isNull);
        await tester.tap(find.byKey(const ValueKey('market-history-previous')));
        await tester.pumpAndSettle();
        expect(requests, hasLength(3));
        expect(jsonDecode(requests.last.queryParameters['qp']), [0, 50]);
        expect(find.text('Foil sticker'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('retries a failed first page on demand', (tester) async {
        final (l, requests) = await _openHistory(
          tester,
          width,
          platform,
          failFirst: true,
        );
        expect(find.text('Foil sticker'), findsNothing);
        await tester.tap(find.text(l.commonRetry));
        await tester.pumpAndSettle();
        expect(requests, hasLength(2));
        expect(jsonDecode(requests.last.queryParameters['qp']), [0, 50]);
        expect(find.text('Foil sticker'), findsOneWidget);
        expect(find.text(l.commonRetry), findsNothing);
      });

      testWidgets('leaving cancels a pending refresh', (tester) async {
        final pending = Completer<void>();
        final (l, requests) = await _openHistory(
          tester,
          width,
          platform,
          pendingRefresh: pending,
        );
        await tester.tap(find.byTooltip(l.commonRefresh));
        await tester.pump(const Duration(milliseconds: 20));
        expect(requests, hasLength(2));
        final token = requests.last.cancelToken!;
        expect(token.isCancelled, isFalse);
        await tester.pageBack();
        await tester.pumpAndSettle();
        expect(token.isCancelled, isTrue);
        pending.complete();
        await tester.pumpAndSettle();
        expect(find.byType(MarketOrdersMenu), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    });
  }
}
