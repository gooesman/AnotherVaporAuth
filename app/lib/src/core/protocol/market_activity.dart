import 'dart:convert';

import '../../services/steam_api_client.dart';
import '../json_coerce.dart';
import '../models/market_history.dart';
import '../models/market_search.dart';
import '../models/steam_guard_account.dart';
import 'community_session.dart';
import 'market_client.dart';

typedef MarketBook = ({int currency, int bid, int ask, int buys, int sells});
typedef MarketSeries = ({
  int currency,
  List<double> prices,
  int start,
  int end,
});
typedef MarketOffer = ({
  String id,
  String price,
  double? wear,
  List<String> extras,
});
typedef MarketDescription = ({bool commodity, List<String> contents});
typedef MarketOrder = ({
  String name,
  int price,
  int currency,
  int remaining,
  int quantity,
});

/// Valve returns the actual order book and history currency separately. Neither
/// endpoint promises to honor the public search currency.
extension MarketActivity on MarketClient {
  Future<Map<String, dynamic>> _query(
    String name,
    List<Object?> params, {
    SteamGuardAccount? account,
    String path = '/market/actions',
  }) async {
    final json = await api.communityGetJson(path, {
      'q': name,
      'qp': jsonEncode(params),
      'l': api.steamLanguage,
    }, cookies: account == null ? null : communityCookies(account));
    final data = json['data'];
    if (name == 'QueryMyHistory' && data is Map) {
      final result = asInt(data['eResult']);
      if (result == 21) throw CommunityAuthException(401, path);
      if (result == 84) throw SteamApiException(84, 'Steam rate limit', path);
    }
    if (data is! Map<String, dynamic> ||
        (data.containsKey('eResult') && asInt(data['eResult']) != 1)) {
      throw const FormatException('Missing market action data');
    }
    return data;
  }

  Future<MarketHistoryPage> marketHistory(
    SteamGuardAccount account,
    int start,
  ) async {
    if (start < 0) throw ArgumentError.value(start, 'start');
    final data = await _query('QueryMyHistory', [start, 50], account: account);
    return MarketHistoryPage.fromJson(data, start);
  }

  Future<MarketBook> orderBook(
    MarketSearchItem item,
    SteamGuardAccount account,
  ) async {
    final result = await _query(
      'Load',
      [item.appid, item.marketHashName],
      path: '/market/orderbook',
      account: account.session.hasAccessToken ? account : null,
    );
    final book = result['data'];
    if (result['success'] != true ||
        book is! Map ||
        asInt(book['eCurrency']) <= 0) {
      throw const FormatException('Invalid order book');
    }
    return (
      currency: asInt(book['eCurrency']),
      bid: asInt(book['amtMaxBuyOrder']),
      ask: asInt(book['amtMinSellOrder']),
      buys: asInt(book['cBuyOrders']),
      sells: asInt(book['cSellOrders']),
    );
  }

  Future<MarketSeries> salesSeries(
    MarketSearchItem item,
    SteamGuardAccount account,
  ) async {
    final data = await _query('QueryPriceHistory', [
      item.appid,
      item.marketHashName,
    ], account: account.session.hasAccessToken ? account : null);
    final source = data['prices'];
    final currency = asInt(data['ecurrency']);
    if (source is! List || currency <= 0) {
      throw const FormatException('Invalid history');
    }
    final values = <double>[];
    var start = 0, end = 0;
    for (final row in source.reversed) {
      if (row is! Map) continue;
      final price = row['price_median'];
      final time = asInt(row['time']);
      if (price is! num ||
          !price.isFinite ||
          price <= 0 ||
          time <= 0 ||
          time >= 10000000000 ||
          (start != 0 && time >= start)) {
        continue;
      }
      start = time;
      if (values.isEmpty) end = time;
      values.add(price.toDouble());
      if (values.length == 60) break;
    }
    if (values.length < 2) throw const FormatException('Insufficient sales');
    return (
      currency: currency,
      prices: values.reversed.toList(),
      start: start,
      end: end,
    );
  }

  Future<MarketDescription> describeItem(MarketSearchItem item) async {
    final data = await _query('QueryDescription', [
      item.appid,
      item.marketHashName,
      null,
    ]);
    if (asInt(data['appid']) != item.appid ||
        data['market_hash_name'] != item.marketHashName) {
      throw const FormatException('Different market item');
    }
    final contents = <String>[];
    final tag = RegExp(
      r'\[container_item\b[^\]]*\]([^\[]+)\[/container_item\]',
    );
    for (final row in _rows(data['descriptions'])) {
      final label = tag.firstMatch('${row['value']}')?.group(1);
      if (label != null) contents.add(label);
    }
    return (
      commodity: data['commodity'] == true || asInt(data['commodity']) == 1,
      contents: contents,
    );
  }

  Future<List<MarketOffer>> offers(
    MarketSearchItem item,
    SteamGuardAccount account,
  ) async {
    final data = await _query(
      'QueryListingsForItem',
      [
        {
          'appid': item.appid,
          // A group ID combines multiple grades and wear variants. Steam's
          // individual bucket selector uses the exact hash with grouping off.
          'strItemName': item.marketHashName,
          'disableGrouping': true,
          'start': 0,
          'filters': {},
          'accessoryFilters': {},
          'propertyFilters': {},
        },
      ],
      account: account.session.hasAccessToken ? account : null,
    );
    if (data['eResult'] != 1 || data['listings'] is! List) {
      throw const FormatException('Invalid offers');
    }
    final offers = <MarketOffer>[];
    for (final row in _rows(data['listings']).take(20)) {
      final desc = row['description'];
      final id = row['listingid']?.toString() ?? '';
      if (desc is! Map ||
          desc['market_hash_name'] != item.marketHashName ||
          asInt(desc['appid']) != item.appid ||
          !RegExp(r'^[1-9]\d*$').hasMatch(id)) {
        continue;
      }
      final asset = row['asset'];
      final extras = <String>[];
      double? wear;
      if (item.appid == 730 && asset is Map) {
        for (final p in _rows(asset['asset_properties'])) {
          final value = p['float_value'];
          if (p['propertyid'] == 2 &&
              value is num &&
              value >= 0 &&
              value <= 1) {
            wear = value.toDouble();
          }
        }
        for (final a in _rows(asset['asset_accessories'])) {
          final info = a['description'];
          if (info is Map && info['name'] is String) {
            extras.add(info['name'] as String);
          }
        }
      }
      offers.add((
        id: id,
        price: row['strSubtotal']?.toString() ?? '',
        wear: wear,
        extras: extras,
      ));
    }
    return offers;
  }

  Future<List<MarketSearchItem>> steamWatchlist(
    SteamGuardAccount account,
  ) async {
    final data = await _query('QueryMyWatchlist', [], account: account);
    if (data['items'] is! List) {
      throw const FormatException('Invalid watchlist');
    }
    final items = <(int, String), MarketSearchItem>{};
    for (final row in _rows(data['items'])) {
      final listing = row['listing'];
      final desc =
          row['description'] ??
          (listing is Map ? listing['description'] : null);
      if (desc is! Map<String, dynamic>) continue;
      try {
        final item = MarketSearchItem.fromJson({'asset_description': desc});
        items[(item.appid, item.marketHashName)] = item;
      } on FormatException {
        continue;
      }
    }
    return items.values.toList();
  }

  Future<({List<MarketOrder> orders, int total})> buyOrders(
    SteamGuardAccount account,
    int start,
  ) async {
    final data = await _query('QueryMyBuyOrders', [
      start,
      20,
      true,
    ], account: account);
    if (data['rgItems'] is! List) {
      throw const FormatException('Invalid buy orders');
    }
    final orders = <MarketOrder>[];
    for (final row in _rows(data['rgItems'])) {
      final order = row['order'], desc = row['description'];
      if (order is! Map ||
          desc is! Map ||
          asInt(order['wallet_currency']) <= 0 ||
          asInt(order['price']) <= 0) {
        throw const FormatException('Incomplete order');
      }
      orders.add((
        name: (desc['market_name'] ?? desc['name'] ?? '').toString(),
        price: asInt(order['price']),
        currency: asInt(order['wallet_currency']),
        remaining: asInt(order['quantity_remaining']),
        quantity: asInt(order['quantity']),
      ));
    }
    return (orders: orders, total: asInt(data['cTotal']));
  }
}

Iterable<Map> _rows(Object? value) =>
    value is List ? value.whereType<Map>() : const [];
