import 'dart:convert';

import 'package:ava/l10n/app_localizations.dart';
import 'package:ava/src/app/providers.dart';
import 'package:ava/src/app/theme.dart';
import 'package:ava/src/core/models/market_search.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:ava/src/ui/market/market_detail_extras.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'narrow details read on demand and keep the actual Steam currency',
    (tester) async {
      final calls = <String>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              final action = r.queryParameters['q'] as String;
              calls.add(action);
              final data = switch (action) {
                'Load' => {
                  'success': true,
                  'data': {
                    'eCurrency': 29,
                    'amtMaxBuyOrder': 100,
                    'amtMinSellOrder': 101,
                    'cBuyOrders': 40,
                    'cSellOrders': 33,
                  },
                },
                'QueryPriceHistory' => {
                  'ecurrency': 29,
                  'prices': [
                    {'time': 1000, 'price_median': 1.2},
                    {'time': 2000, 'price_median': 1.3},
                  ],
                },
                'QueryDescription' => {
                  'appid': 730,
                  'market_hash_name': 'Case',
                  'descriptions': [
                    {
                      'value':
                          '[container_item index="0"]Rifle[/container_item]',
                    },
                  ],
                },
                _ => throw StateError(action),
              };
              h.resolve(
                Response<String>(
                  requestOptions: r,
                  statusCode: 200,
                  data: jsonEncode({'data': data}),
                ),
              );
            },
          ),
        );
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            marketClientProvider.overrideWithValue(
              MarketClient(SteamApiClient(dio: dio)),
            ),
          ],
          child: MaterialApp(
            theme: buildAvaTheme(AvaThemeVariant.dark),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: AlertDialog(
                content: SizedBox(
                  width: 420,
                  child: SingleChildScrollView(
                    child: MarketDetailExtras(
                      item: const MarketSearchItem(
                        appid: 730,
                        marketHashName: 'Case',
                        name: 'Case',
                      ),
                      currency: 23,
                      account: SteamGuardAccount(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      expect(calls, isEmpty);
      await tester.tap(find.byIcon(Icons.show_chart));
      await tester.pumpAndSettle();
      expect(
        calls,
        unorderedEquals(['QueryDescription', 'QueryPriceHistory', 'Load']),
      );
      expect(find.textContaining('HKD 1.01'), findsOneWidget);
      expect(find.textContaining('HKD 1.30'), findsOneWidget);
      expect(find.textContaining('CNY'), findsNothing);
      expect(find.byType(ExpansionTile), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
