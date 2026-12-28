import 'dart:convert';

import 'package:ava/src/core/models/confirmation.dart';
import 'package:ava/src/core/models/market_search.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/models/steam_item.dart';
import 'package:ava/src/core/protocol/market_activity.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:ava/src/ui/market/market_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final account = SteamGuardAccount();
  const item = MarketSearchItem(
    appid: 730,
    marketHashName: 'Case',
    name: 'Case',
  );
  const desc = {'appid': 730, 'market_hash_name': 'Case', 'name': 'Box'};
  final requests = <RequestOptions>[];
  Object? result;
  final dio = Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) {
          requests.add(r);
          h.resolve(
            Response<String>(
              requestOptions: r,
              statusCode: 200,
              data: jsonEncode({'data': result}),
            ),
          );
        },
      ),
    );
  final market = MarketClient(SteamApiClient(dio: dio));
  setUp(() {
    requests.clear();
    result = null;
  });

  test(
    'Steam book retains its actual currency and uses a public query when signed out',
    () async {
      result = {
        'success': true,
        'data': {
          'eCurrency': 29,
          'amtMinSellOrder': 102,
          'amtMaxBuyOrder': 98,
          'cBuyOrders': 2,
          'cSellOrders': 4,
        },
      };
      expect(await market.orderBook(item, account), (
        currency: 29,
        bid: 98,
        ask: 102,
        buys: 2,
        sells: 4,
      ));
      final r = requests.single;
      expect(r.uri.path, '/market/orderbook');
      expect(r.headers['x-valve-request-type'], 'queryAction');
      expect(r.headers.containsKey('Cookie'), isFalse);
      expect(jsonDecode(r.queryParameters['qp']), [730, 'Case']);
      result = {
        'success': true,
        'data': {'amtMaxBuyOrder': 99},
      };
      await expectLater(market.orderBook(item, account), throwsFormatException);
    },
  );
  test(
    'median series keeps the last 60 dated samples and rejects missing currency',
    () async {
      final prices = [
        for (var i = 1; i <= 90; i++) {'time': i, 'price_median': i * 1.5},
        {'time': 91, 'price_median': -1},
      ];
      result = {'ecurrency': 23, 'prices': prices};
      final s = await market.salesSeries(item, account);
      expect(s.prices.length, 60);
      expect((s.start, s.end, s.prices.last), (31, 90, 135.0));
      result = {'prices': prices};
      await expectLater(
        market.salesSeries(item, account),
        throwsFormatException,
      );
    },
  );
  test(
    'container contents accept only item tags, not arbitrary HTML',
    () async {
      result = {
        ...desc,
        'commodity': true,
        'descriptions': [
          {'value': '[container_item index="0"]Rifle[/container_item]'},
          {'value': '<img src="example">'},
        ],
      };
      final d = await market.describeItem(item);
      expect(d.contents, ['Rifle']);
      expect(d.commodity, isTrue);
    },
  );
  test(
    'individual CS listings keep their own wear and accessories and reject other variants',
    () async {
      result = {
        'eResult': 1,
        'listings': [
          {
            'listingid': '52',
            'description': desc,
            'strSubtotal': 'HK\$2',
            'asset': {
              'asset_properties': [
                {'propertyid': 2, 'float_value': .123},
              ],
              'asset_accessories': [
                {
                  'description': {'name': 'Sticker'},
                },
              ],
            },
          },
          {
            'listingid': '53',
            'description': {...desc, 'market_hash_name': 'Other'},
          },
        ],
      };
      final listing = (await market.offers(item, account)).single;
      final query = jsonDecode(requests.single.queryParameters['qp']).single;
      expect(query['strItemName'], item.marketHashName);
      expect(query['disableGrouping'], isTrue);
      expect((listing.id, listing.wear), ('52', .123));
      expect(listing.extras, ['Sticker']);
    },
  );
  test(
    'watchlist import deduplicates products and skips unsupported entries',
    () async {
      result = {
        'items': [
          {'description': desc},
          {
            'listing': {'description': desc},
          },
          {'type': 'query'},
        ],
      };
      expect(
        (await market.steamWatchlist(account)).single.marketHashName,
        'Case',
      );
      expect(requests.single.queryParameters['q'], 'QueryMyWatchlist');
    },
  );
  test(
    'buy orders request one private page and preserve fill quantities',
    () async {
      result = {
        'eResult': 1,
        'cTotal': 21,
        'rgItems': [
          {
            'description': desc,
            'order': {
              'price': 123,
              'wallet_currency': 23,
              'quantity': '5',
              'quantity_remaining': '2',
            },
          },
        ],
      };
      final page = await market.buyOrders(account, 20);
      expect(page.orders.single.remaining, 2);
      expect(page.total, 21);
      expect(jsonDecode(requests.single.queryParameters['qp']), [20, 20, true]);
    },
  );
  test('only an unambiguous type 14 price change can be reviewed inline', () {
    Confirmation conf(int type, String creator) => Confirmation.fromJson({
      'id': '7',
      'nonce': '8',
      'type': type,
      'creator_id': creator,
      'summary': ['Price change'],
    });
    final change = conf(14, '55');
    expect(
      priceConfirmation([conf(3, '55'), conf(2, '55'), conf(14, '6')], '55'),
      isNull,
    );
    expect(priceConfirmation([change, change], '55'), isNull);
    expect(priceConfirmation([change, conf(3, '55')], '55'), same(change));
  });
  test(
    'discard posts only the price-change ID and requires a positive acknowledgement',
    () async {
      result = 1;
      expect(await market.api.discardPriceChange('55', {}), isTrue);
      final r = requests.single;
      expect(r.data, {
        'm': 'DiscardSellListingPriceChange',
        'mp': ['55'],
      });
      expect(r.followRedirects, isFalse);
      result = {'success': true};
      expect(await market.api.discardPriceChange('55', {}), isFalse);
      final listing = MarketListing.fromJson({
        'listingid': '55',
        'active': 1,
        'has_pending_price_change': true,
        'currencyid': 2023,
        'price': 110,
      });
      expect(listing.hasPendingPriceChange, isTrue);
      expect(listing.canReprice, isFalse);
      await expectLater(
        market.reprice(account, listing, 100),
        throwsArgumentError,
      );
      expect(requests.length, 2);
    },
  );
}
