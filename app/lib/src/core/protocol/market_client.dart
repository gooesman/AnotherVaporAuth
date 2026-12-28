import 'dart:convert';

import '../../services/debug_log.dart';
import '../../services/steam_api_client.dart';
import '../../services/steam_request_scope.dart';
import '../json_coerce.dart';
import '../market_fees.dart';
import '../models/market_search.dart';
import '../models/steam_guard_account.dart';
import '../models/steam_item.dart';
import 'community_session.dart';

/// Result of listing an item for sale.
class SellResult {
  final bool success;
  final bool requiresConfirmation;
  final String? mobileListingId;
  final String? message;
  const SellResult({
    required this.success,
    this.requiresConfirmation = false,
    this.mobileListingId,
    this.message,
  });

  /// The inventory sell dialog sends type 3 and the returned listingid to
  /// Steam Guard only for a successful sale explicitly requiring mobile auth.
  factory SellResult.fromJson(Map<String, dynamic> json) {
    bool yes(Object? value) => value == true || value == 1 || value == '1';
    final success = yes(json['success']);
    final requires = yes(json['requires_confirmation']);
    final mobile = yes(json['needs_mobile_confirmation']);
    final possibleEmail =
        !const [null, false, 0, '0'].contains(json['needs_email_confirmation']);
    final id = '${json['listingid']}';
    return SellResult(
      success: success,
      requiresConfirmation: requires || mobile || possibleEmail,
      mobileListingId:
          success && requires && mobile && !possibleEmail && validId(id)
          ? id
          : null,
      message: json['message']?.toString(),
    );
  }

  static bool validId(String value) =>
      RegExp(r'^[1-9][0-9]{0,19}$').hasMatch(value) &&
      (value.length < 20 || value.compareTo('18446744073709551615') <= 0);
}

enum ListingPriceResult {
  updated,
  confirmMobile,
  confirmEmail,
  cooldown,
  unconfirmed,
}

/// A throttled listing snapshot is for display only, never a batch input.
class ListingsRateLimit extends SteamApiException {
  final List<MarketListing> partial;
  final Set<MarketListingState> completed;
  ListingsRateLimit(
    SteamApiException cause,
    Iterable<MarketListing> rows, {
    Set<MarketListingState> completed = const {},
  }) : partial = List.unmodifiable(rows),
       completed = Set.unmodifiable(completed),
       super(
         84,
         cause.message,
         cause.method,
         httpStatus: cause.httpStatus,
         retryAfter: cause.retryAfter,
       );
}

/// Steam Community Market operations for one account: price lookup, listing an
/// item for sale, listing management. All writes are POST form bodies with a
/// generated `sessionid` (sent as both a cookie and a form field) and a Referer.
class MarketClient {
  final SteamApiClient api;
  final Duration listingInterval;
  MarketClient(
    this.api, {
    this.listingInterval = const Duration(milliseconds: 750),
  });

  String _inventoryReferer(SteamGuardAccount a) =>
      '${SteamApiClient.communityBase}/profiles/${a.steamId}/inventory';

  /// Reads one public item search page. Its prices may ignore [currency]; the
  /// caller obtains selected-currency quotes separately. No account cookies,
  /// login, or retries are needed for this page request. A caller's
  /// SteamRequestScope supplies cancellation and its whole-operation deadline
  /// through SteamApiClient (the search screen uses twelve seconds).
  Future<MarketSearchPage> search({
    required String query,
    int? appid,
    required int currency,
    int start = 0,
    int count = 20,
  }) async {
    if (appid != null && (appid <= 0 || appid > 0x7fffffff)) {
      throw ArgumentError.value(appid, 'appid');
    }
    if (currency <= 0 || currency > 1000) {
      throw ArgumentError.value(currency, 'currency');
    }
    if (start < 0 || start > 0x7fffffff - 20) {
      throw ArgumentError.value(start, 'start');
    }
    if (count <= 0) throw ArgumentError.value(count, 'count');
    if (query.length > 512 || RegExp(r'[\x00-\x1f\x7f]').hasMatch(query)) {
      throw ArgumentError.value(query, 'query');
    }
    final pageSize = count.clamp(1, 20);
    const path = '/market/actions';
    final json = await api.communityGetJson(path, {
      'q': 'Search',
      'qp': jsonEncode([
        {
          'appid': ?appid,
          'strQuery': query.trim(),
          'filters': const {},
          'accessoryFilters': const {},
          'price': {'eCurrency': currency},
          'start': start,
        },
      ]),
      'l': api.steamLanguage,
    });
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      // HTTP 429 already throws in the shared transport. Also retain an
      // explicit RateLimitExceeded in a 2xx JSON response, without guessing
      // from arbitrary message text.
      final result = json['eresult'];
      final rateLimited = (result is int && result == 84) || result == '84';
      throw SteamApiException(
        rateLimited ? 84 : 2,
        rateLimited
            ? 'Steam market search rate limited'
            : 'Steam market search failed',
        path,
      );
    }
    return MarketSearchPage.fromJson(
      data,
      expectedStart: start,
      maximumPageSize: pageSize,
    );
  }

  /// Historical sale prices for the item (for a trend sparkline). Returns the
  /// most recent [points] price values, or empty on failure. Requires login.
  Future<List<double>> priceHistory(
    SteamGuardAccount account,
    int appid,
    String marketHashName, {
    int points = 60,
  }) async {
    final sid = newCommunitySessionId();
    try {
      final json = await api.communityGetJson('/market/pricehistory/', {
        'appid': '$appid',
        'market_hash_name': marketHashName,
      }, cookies: communityCookies(account, sessionId: sid));
      if (json['success'] != true) return const [];
      final prices = (json['prices'] as List?) ?? const [];
      final values = <double>[];
      for (final p in prices) {
        if (p is List && p.length >= 2 && p[1] is num) {
          values.add((p[1] as num).toDouble());
        }
      }
      return values.length > points
          ? values.sublist(values.length - points)
          : values;
    } catch (_) {
      return const [];
    }
  }

  /// Reference price for an item (localized strings). Null on failure/rate-limit.
  Future<MarketPrice?> priceOverview(
    int appid,
    String marketHashName,
    int currency,
  ) async {
    try {
      return await priceOverviewChecked(appid, marketHashName, currency);
    } catch (_) {
      return null;
    }
  }

  /// Same read as [priceOverview], retaining failures so the search queue can
  /// stop on rate limits. Unlike search/render, this endpoint takes the quote
  /// currency. Never substitute the search response's currency-less amount.
  Future<MarketPrice?> priceOverviewChecked(
    int appid,
    String marketHashName,
    int currency,
  ) async {
    final json = await api.communityGetJson('/market/priceoverview/', {
      'appid': '$appid',
      'currency': '$currency',
      'market_hash_name': marketHashName,
    });
    if (json['success'] != true) {
      final result = json['eresult'];
      if (result == 84 || result == '84') {
        throw SteamApiException(
          84,
          'Steam market price rate limited',
          '/market/priceoverview/',
        );
      }
      return null;
    }
    return MarketPrice.fromJson(json);
  }

  /// Like Steam's inventory sell dialog, ask for the game's rates and caps
  /// using the signed-in wallet, then verify the currency on both fees.
  Future<MarketFees> feeStructure(
    SteamGuardAccount account,
    int appid,
    WalletInfo wallet,
  ) async {
    if (!wallet.hasMarketRounding || appid <= 0) {
      throw const FormatException('Steam market wallet unavailable.');
    }
    const path = '/market/ajaxfeestructure/';
    final json = await api.communityGetJson(path, {
      'appid': '$appid',
    }, cookies: communityCookies(account));
    if (json['needauth'] == true || json['needsauth'] == true) {
      throw CommunityAuthException(401, path);
    }
    return MarketFees.fromJson(wallet, json);
  }

  /// Lists [item] for sale. [priceReceive] is the amount the seller receives, in
  /// the wallet's minor units. On success Steam usually needs a mobile
  /// confirmation to finalize the listing.
  Future<SellResult> sell(
    SteamGuardAccount account,
    InventoryItem item,
    int priceReceive, {
    String? assetId,
  }) async {
    final sid = newCommunitySessionId();
    final json = await api.communityPostJson(
      '/market/sellitem/',
      {
        'sessionid': sid,
        'appid': '${item.appid}',
        'contextid': item.contextId,
        'assetid': assetId ?? item.assetId,
        'amount': '1',
        'price': '$priceReceive',
      },
      cookies: communityCookies(account, sessionId: sid),
      referer: _inventoryReferer(account),
    );
    if (json['needauth'] == true || json['needsauth'] == true) {
      throw CommunityAuthException(401, '/market/sellitem/');
    }
    final result = SellResult.fromJson(json);
    dlog(
      'sellitem ${item.marketHashName} price=$priceReceive '
      '-> success=${result.success} conf=${result.requiresConfirmation}',
    );
    return result;
  }

  static const _categories = {
    'active': MarketListingState.active,
    'onhold': MarketListingState.onHold,
    'pendingconfirmation': MarketListingState.pendingConfirmation,
  };
  static const _listingPage = '/market/activelistings';

  /// Use the first page of each category embedded in Steam's signed-in page.
  /// Query individual actions only for absent categories or later pages.
  Future<List<MarketListing>> myListings(
    SteamGuardAccount account, {
    int count = 100,
  }) async {
    requireAccessToken(account);
    final cookies = communityCookies(account);
    final size = count.clamp(1, 100);
    final groups = {
      for (final key in _categories.keys) key: <String, MarketListing>{},
    };
    final completed = <MarketListingState>{};
    // Later states override earlier ones if a listing moved between reads.
    Iterable<MarketListing> merged() =>
        {for (final group in groups.values) ...group}.values;

    final started = Stopwatch()..start();
    try {
      final html = await api.communityGetText(
        _listingPage,
        query: {'l': api.steamLanguage},
        cookies: cookies,
      );
      final pages = _listingPages(html, account.steamId);
      // Consume all embedded pages before deciding what still needs HTTP.
      var limited = false;
      for (final entry in _categories.entries) {
        final page = pages[entry.key];
        if (page == null) continue;
        if (asInt(page['eResult']) == 84) {
          limited = true;
        } else if (_appendListings(page, entry.key, groups[entry.key]!)) {
          completed.add(entry.value);
        }
      }
      if (limited) throw SteamApiException(84, 'Steam rate limit', _listingPage);

      for (final entry in _categories.entries) {
        if (completed.contains(entry.value)) continue;
        final category = entry.key;
        final group = groups[category]!;
        while (true) {
          final wait = listingInterval - started.elapsed;
          if (wait > Duration.zero) await Future<void>.delayed(wait);
          final cancelled = SteamRequestScope.currentCancelToken?.cancelError;
          if (cancelled != null) throw cancelled;
          started.reset();
          final response = await api.communityGetJson('/market/actions', {
            'q': 'QueryMyListings',
            'qp': jsonEncode([
              group.length,
              size,
              {'category': category, 'bGetAllData': true},
            ]),
            'l': api.steamLanguage,
          }, cookies: cookies);
          if (response['needauth'] == true || response['needsauth'] == true) {
            throw CommunityAuthException(401, '/market/actions');
          }
          if (_appendListings(response['data'], category, group)) break;
        }
        completed.add(entry.value);
      }
      return merged().toList();
    } on SteamApiException catch (error) {
      if (error.eresult != 84 && error.httpStatus != 429) rethrow;
      throw ListingsRateLimit(error, merged(), completed: completed);
    }
  }

  static final _ssrScript = RegExp(
    r'''<script\b[^>]*\sid\s*=\s*["']valve-ssr-data["'][^>]*>''',
    caseSensitive: false,
  );

  /// Decode only Valve's JSON bootstrap, never scripts or rendered item text.
  static Map<String, Map> _listingPages(String html, int steamId) {
    final script = _ssrScript.firstMatch(html);
    if (script == null) return const {};
    final end = html.indexOf('</script>', script.end);
    if (end < 0) throw const FormatException('Truncated market page');
    final root = jsonDecode(html.substring(script.end, end));
    final user = root is Map ? root['UserConfig'] : null;
    if (user is! Map ||
        user['logged_in'] != true ||
        user['steamid'].toString() != steamId.toString()) {
      throw CommunityAuthException(401, _listingPage);
    }
    final context = root['renderContext'];
    final encoded = context is Map ? context['queryData'] : null;
    final cache = encoded is String ? jsonDecode(encoded) : encoded;
    final queries = cache is Map ? cache['queries'] : null;
    if (queries is! List) return const {};
    final pages = <String, Map>{};
    for (final query in queries.whereType<Map>()) {
      final key = query['queryKey'];
      if (key is! List ||
          key.length != 4 ||
          key.first != 'listings' ||
          key[2] != 0 ||
          key[1] is! Map) {
        continue;
      }
      final options = key[1] as Map;
      final category = options['category'];
      // Summary entries have the same key except for bGetAllData.
      if (options['bGetAllData'] != true || !_categories.containsKey(category)) {
        continue;
      }
      final state = query['state'];
      if (state is! Map) continue;
      final data = state['data'];
      if (data is! Map) continue;
      final result = asInt(data['eResult']);
      if (state['status'] == 'success' || result == 84 || result == 21) {
        pages[category] = data;
      }
    }
    return pages;
  }

  /// Returns true only when all rows for this category are accounted for.
  static bool _appendListings(
    Object? data,
    String category,
    Map<String, MarketListing> listings,
  ) {
    final result = data is Map ? asInt(data['eResult']) : 0;
    if (result == 21) throw CommunityAuthException(401, '/market/actions');
    if (result == 84) {
      throw SteamApiException(84, 'Steam rate limit', '/market/actions');
    }
    if (data is! Map || result != 1) {
      throw const FormatException('Steam market listings are unavailable.');
    }
    final total = asIntOrNull(data['cTotal'] ?? data['cTotalListings']);
    final rows =
        data['rgItems'] ?? data['rgListings'] ?? (total == 0 ? const [] : null);
    final more = data['bMore'] == true || asInt(data['bMore']) == 1;
    if (rows is! List ||
        (total == null && !data.containsKey('bMore')) ||
        (total != null && listings.length + rows.length > total)) {
      throw const FormatException('Invalid Steam listing page.');
    }
    for (final row in rows) {
      final item = _parseListing(row, category);
      if (listings.containsKey(item.listingId)) {
        throw const FormatException('Duplicate Steam listing in category.');
      }
      listings[item.listingId] = item;
    }
    if (total != null ? listings.length == total : !more) return true;
    if (rows.isEmpty) {
      throw const FormatException('Steam market pagination ended early.');
    }
    return false;
  }

  static MarketListing _parseListing(Object? row, String category) {
    if (row is! Map) throw const FormatException('Invalid Steam listing.');
    final listing = row['listing'] ?? row;
    if (listing is! Map ||
        !RegExp(r'^[1-9]\d*$').hasMatch('${listing['listingid']}')) {
      throw const FormatException('Invalid Steam listing ID.');
    }
    final description = row['description'] ?? listing['description'];
    final asset = listing['asset'] ?? row['asset'];
    final status = asInt(listing['status']);
    final state = switch (category) {
      'pendingconfirmation' => MarketListingState.pendingConfirmation,
      'onhold' => MarketListingState.onHold,
      _ when status == 17 => MarketListingState.pendingConfirmation,
      _ when status == 19 => MarketListingState.onHold,
      _ when status != 0 && status != 1 && status != 2 =>
        MarketListingState.inactive,
      _ => null,
    };
    final steamFee = asIntOrNull(listing['steam_fee']);
    final publisherFee = asIntOrNull(listing['publisher_fee']);
    return MarketListing.fromJson({
      ...Map<String, dynamic>.from(listing),
      'active': listing['active'] ?? (status == 1 || status == 2),
      if (listing['fee'] == null && steamFee != null && publisherFee != null)
        'fee': steamFee + publisherFee,
      'asset': <String, dynamic>{
        if (asset is Map) ...Map<String, dynamic>.from(asset),
        if (description is Map) ...Map<String, dynamic>.from(description),
      },
    }, state: state);
  }

  /// Updates the existing sell listing at the seller's original per-unit currency.
  Future<ListingPriceResult> reprice(
    SteamGuardAccount account,
    MarketListing listing,
    int unitPrice,
  ) async {
    if (!listing.canReprice ||
        !RegExp(r'^[1-9]\d*$').hasMatch(listing.listingId) ||
        unitPrice <= 0 ||
        unitPrice > 0x7fffffff ||
        unitPrice == listing.originalUnitPrice) {
      throw ArgumentError('Invalid listing or unit price');
    }
    final data = await api.updateSellListingPrice(
      listing.listingId,
      unitPrice,
      listing.listingCurrencyId!,
      communityCookies(account),
    );
    final result = data['eResult'] == 1
        ? data['eUpdateResult']
        : data['eResult'];
    if (result == 84) return ListingPriceResult.cooldown;
    if (result != 1) return ListingPriceResult.unconfirmed;
    return switch (data['bRequiresConfirmation']) {
      true =>
        data['eConfirmationMethod'] == 2
            ? ListingPriceResult.confirmMobile
            : ListingPriceResult.confirmEmail,
      false || null => ListingPriceResult.updated,
      _ => ListingPriceResult.unconfirmed,
    };
  }

  /// Cancels/removes an active listing.
  Future<bool> cancel(SteamGuardAccount account, String listingId) async {
    final sid = newCommunitySessionId();
    try {
      final json = await api.communityPostJson(
        '/market/removelisting/$listingId',
        {'sessionid': sid},
        cookies: communityCookies(account, sessionId: sid),
        referer: '${SteamApiClient.communityBase}/market/',
      );
      final ok = isCancelSuccess(json);
      dlog('removelisting $listingId -> success=$ok');
      return ok;
    } catch (_) {
      return false;
    }
  }

  /// Whether a `/market/removelisting/` response actually confirms the
  /// listing was removed. Steam's normal success reply has no body worth
  /// parsing — [SteamApiClient.communityPostJson] decodes an empty/bare-list
  /// body as `{}` — so an empty object (no failure markers) counts as
  /// success. An explicit `success: false`, or a needs-reauth marker, is a
  /// failure regardless of the lack of a thrown exception; any other
  /// explicit `success` value must equal `true`. Pure/static so it's
  /// unit-testable without a network stack.
  static bool isCancelSuccess(Map<String, dynamic> json) {
    if (json['needauth'] == true || json['needsauth'] == true) return false;
    return json.isEmpty || json['success'] == true;
  }
}
