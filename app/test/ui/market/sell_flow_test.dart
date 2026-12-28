import 'package:ava/l10n/app_localizations.dart';
import 'package:ava/src/app/providers.dart';
import 'package:ava/src/app/theme.dart';
import 'package:ava/src/core/models/session_data.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/models/steam_item.dart';
import 'package:ava/src/services/account_store.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:ava/src/services/storage_provider.dart';
import 'package:ava/src/ui/market/sell_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Controller extends AppController {
  @override
  Future<AppData> build() async => AppData(
    store: AccountStore(MemoryStorageProvider()),
    accounts: const [],
    locked: false,
  );
}

// Exercise MarketClient and ConfirmationsClient together without HTTP.
class _Api extends SteamApiClient {
  int currency = 23;
  int snapshots = 0;
  bool failSnapshot = false;
  final sales = <Map<String, dynamic>>[];
  final approvals = <Map<String, dynamic>>[];
  String? feeApp;
  String? feeCookie;

  @override
  Future<Map<String, dynamic>> communityGetJson(
    String path,
    Map<String, dynamic> query, {
    Map<String, String>? cookies,
  }) async {
    if (path == '/market/ajaxfeestructure/') {
      feeApp = query['appid'] as String?;
      feeCookie = cookies?['steamLoginSecure'];
      return {
        'success': 1,
        'steam_fee': {
          'ecurrency': currency,
          'fee_rate': '0.05',
          'fee_cap': '12',
        },
        'publisher_fee': {
          'ecurrency': currency,
          'fee_rate': '0.1',
          'fee_cap': '40',
        },
      };
    }
    if (path == '/mobileconf/getlist') {
      snapshots++;
      if (failSnapshot) throw const FormatException('Unavailable');
      return {
        'success': true,
        'conf': [
          for (final id in [
            10,
            if (snapshots > 1) ...[11, 12, 13],
          ])
            {'type': 3, 'id': '7$id', 'nonce': '8$id', 'creator_id': '$id'},
        ],
      };
    }
    return {};
  }

  @override
  Future<Map<String, dynamic>> communityPostJson(
    String path,
    Map<String, dynamic> form, {
    Map<String, String>? cookies,
    String? referer,
  }) async {
    if (path == '/market/sellitem/') {
      sales.add(form);
      return {
        'success': true,
        'requires_confirmation': true,
        'needs_mobile_confirmation': 1,
        if (form['assetid'] == '201') 'listingid': '11',
      };
    }
    approvals.add(form);
    return {'success': true};
  }
}

Future<AppLocalizations> _open(WidgetTester tester, _Api api) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appControllerProvider.overrideWith(_Controller.new),
        apiClientProvider.overrideWithValue(api),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildAvaTheme(AvaThemeVariant.light),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => SellSheet(
                  account: SteamGuardAccount(
                    session: SessionData(
                      steamId: 76561198000000123,
                      accessToken: 'fake',
                    ),
                    identitySecret: 'YQ==',
                  ),
                  item: const InventoryItem(
                    appid: 730,
                    contextId: '2',
                    assetId: '201',
                    classId: '11',
                    instanceId: '0',
                    amount: 1,
                    marketHashName: 'Item',
                    name: 'Item',
                    type: '',
                    iconUrl: '',
                    marketable: true,
                    tradable: true,
                    publisherFeePct: 0.2,
                  ),
                  assetIds: const ['201', '202'],
                  wallet: const WalletInfo(
                    currency: 23,
                    steamFeePct: 0.05,
                    publisherFeePct: 0.10,
                    marketMinimum: 7,
                    currencyIncrement: 1,
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
  return AppLocalizations.of(tester.element(find.byType(SellSheet)));
}

void main() {
  testWidgets('fee and auto-confirm messages fit a short sheet', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 340);
    addTearDown(tester.view.reset);
    final api = _Api();
    final l = await _open(tester, api);
    await tester.enterText(find.byType(TextField).last, '1.16');
    await tester.pump();
    await tester.ensureVisible(find.text(l.marketAutoConfirm));
    await tester.tap(find.text(l.marketAutoConfirm));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text(l.marketListButton), findsOneWidget);
    expect(find.text(l.marketAutoConfirmInfo), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'mismatched fees disable listing until retry, unattainable totals clear the quote',
    (tester) async {
      final api = _Api()..currency = 1;
      final l = await _open(tester, api);
      expect(api.feeApp, '730');
      expect(api.feeCookie, contains('fake'));
      expect(find.text(l.marketFeesUnavailable), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField).first).enabled,
        isFalse,
      );
      api.currency = 23;
      await tester.tap(find.text(l.commonRetry));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, '-10.00');
      await tester.pump();
      expect(find.text(l.marketInvalidPrice), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, '10,00');
      await tester.pump();
      expect(find.text('10.52'), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, '1.16');
      await tester.pump();
      expect(find.text(l.marketInexactPrice), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField).first).controller!.text,
        isEmpty,
      );
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
      expect(api.sales, isEmpty);
    },
  );

  testWidgets(
    'posts exact seller amounts and confirms only the identified sale',
    (tester) async {
      final api = _Api();
      final l = await _open(tester, api);
      await tester.enterText(find.byType(TextField).last, '10.52');
      await tester.tap(find.text(l.marketMax));
      await tester.tap(find.text(l.marketAutoConfirm));
      await tester.pumpAndSettle();
      expect(find.text('10.00'), findsOneWidget);
      await tester.tap(find.text(l.marketListButton));
      await tester.pumpAndSettle();
      expect(api.sales.map((sale) => sale['assetid']), ['201', '202']);
      expect(api.sales.map((sale) => sale['price']), ['1000', '1000']);
      expect(api.snapshots, 2);
      expect(api.approvals.single['cid[]'], ['711']);
      expect(api.approvals.single['ck[]'], ['811']);
      expect(find.text(l.marketConfirmPartial(1, 2)), findsOneWidget);
    },
  );

  for (final auto in [true, false]) {
    testWidgets(
      'manual confirmation when ${auto ? "snapshot fails" : "auto-confirm is off"}',
      (tester) async {
        final api = _Api()..failSnapshot = true;
        final l = await _open(tester, api);
        await tester.enterText(find.byType(TextField).first, '10.00');
        if (auto) await tester.tap(find.text(l.marketAutoConfirm));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l.marketListButton));
        await tester.pumpAndSettle();
        expect(api.sales, hasLength(1));
        expect(api.snapshots, auto ? 1 : 0);
        expect(api.approvals, isEmpty);
        expect(find.text(l.marketListed), findsOneWidget);
      },
    );
  }
}
