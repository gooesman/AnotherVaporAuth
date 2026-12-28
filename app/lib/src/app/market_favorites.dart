import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../core/models/market_search.dart';
import '../core/protocol/market_client.dart' show SellResult;
import '../services/storage_provider.dart';
import 'providers.dart';

typedef MarketFavoriteInfo = ({String alias, String group});

extension MarketFavoriteIdentity on MarketSearchItem {
  (int, String) get favoriteKey => (appid, marketHashName);
}

/// Product keys and saved searches deliberately exclude labels, so renaming
/// a favorite does not change its sync identity.
class MarketFavorites {
  const MarketFavorites({
    this.items = const [],
    this.currency,
    this.searches = const [],
    this.info = const {},
    this.pins = const {},
  });

  final List<MarketSearchItem> items;
  final int? currency;
  final List<SavedMarketSearch> searches;
  final Map<Object, MarketFavoriteInfo> info;
  final Map<(int, String), Set<String>> pins;

  bool isPinned(MarketSearchItem item, String listingId) =>
      pins[item.favoriteKey]?.contains(listingId) == true;

  bool get isNotEmpty => items.isNotEmpty || searches.isNotEmpty;

  bool contains(MarketSearchItem item) =>
      items.any((saved) => saved.favoriteKey == item.favoriteKey);

  MarketFavorites _with({
    List<MarketSearchItem>? items,
    int? currency,
    List<SavedMarketSearch>? searches,
    Map<Object, MarketFavoriteInfo>? info,
    Map<(int, String), Set<String>>? pins,
  }) => MarketFavorites(
    items: items ?? this.items,
    currency: currency ?? this.currency,
    searches: searches ?? this.searches,
    info: info ?? this.info,
    pins: pins ?? this.pins,
  );

  Map<String, String> _labels(Object key) {
    final value = info[key];
    return {
      if (value != null && value.alias.isNotEmpty) 'alias': value.alias,
      if (value != null && value.group.isNotEmpty) 'group': value.group,
    };
  }

  Map<String, dynamic> toJson() => {
    'currency': currency,
    if (searches.isNotEmpty)
      'searches': [
        for (final search in searches)
          {
            'query': search.query,
            'appid': ?search.appid,
            'currency': search.currency,
            'min': ?search.filter.min,
            'max': ?search.filter.max,
            'sort': search.filter.sort.name,
            ..._labels(search),
          },
      ],
    'items': [
      for (final item in items)
        {
          'appid': item.appid,
          'market_hash_name': item.marketHashName,
          'name': item.name,
          'icon_url': item.iconUrl,
          'type': item.type,
          'rarity_color': item.rarityColor,
          if (pins[item.favoriteKey]?.isNotEmpty == true)
            'listing_ids': pins[item.favoriteKey]!.toList(),
          ..._labels(item.favoriteKey),
        },
    ],
  };

  factory MarketFavorites.fromJson(Map<String, dynamic> json) {
    final currency = json['currency'];
    final entries = json['items'];
    if ((currency != null &&
            (currency is! int || currency < 1 || currency > 32)) ||
        entries is! List) {
      throw const FormatException('Invalid market favorites');
    }
    final info = <Object, MarketFavoriteInfo>{};
    void readLabels(Map entry, Object key) {
      String read(String field) {
        if (!entry.containsKey(field)) return '';
        final value = entry[field];
        if (value is! String ||
            value.length > 100 ||
            RegExp(r'[\x00-\x1f\x7f]').hasMatch(value)) {
          throw const FormatException('Invalid market favorite label');
        }
        return value.trim();
      }

      final value = (alias: read('alias'), group: read('group'));
      if (value.alias.isNotEmpty || value.group.isNotEmpty) info[key] = value;
    }

    final searches = <SavedMarketSearch>{};
    if (json.containsKey('searches')) {
      final saved = json['searches'];
      if (saved is! List) throw const FormatException('Invalid saved searches');
      for (final entry in saved) {
        if (entry is! Map) throw const FormatException('Invalid saved search');
        final search = parseSavedMarketSearch(entry);
        searches.add(search);
        readLabels(entry, search);
      }
    }
    final items = <(int, String), MarketSearchItem>{};
    final pins = <(int, String), Set<String>>{};
    for (final entry in entries) {
      if (entry is! Map<String, dynamic>) {
        throw const FormatException('Invalid market favorite');
      }
      final appid = entry['appid'];
      final hash = entry['market_hash_name'];
      if (appid is! int ||
          appid <= 0 ||
          hash is! String ||
          hash.isEmpty ||
          hash.length > 4096) {
        throw const FormatException('Invalid market favorite identity');
      }
      String text(String key) {
        final value = entry[key];
        if (value is! String || value.length > 8192) {
          throw const FormatException('Invalid market favorite metadata');
        }
        return value;
      }

      readLabels(entry, (appid, hash));
      if (entry.containsKey('listing_ids')) {
        final ids = entry['listing_ids'];
        if (ids is! List ||
            ids.any((id) => id is! String || !SellResult.validId(id))) {
          throw const FormatException('Invalid market listing ID');
        }
        if (ids.isNotEmpty) {
          pins[(appid, hash)] = Set.unmodifiable(ids.cast<String>());
        }
      }
      final icon = text('icon_url');
      final color = text('rarity_color');
      final uri = Uri.tryParse(icon);
      // A synced image must not become a request to an arbitrary host.
      final safeIcon =
          uri != null &&
          uri.scheme == 'https' &&
          uri.host == 'community.fastly.steamstatic.com' &&
          uri.userInfo.isEmpty &&
          !uri.hasPort &&
          !uri.hasQuery &&
          !uri.hasFragment &&
          RegExp(
            r'^/economy/image/[A-Za-z0-9_-]+/128fx128f$',
          ).hasMatch(uri.path);
      items[(appid, hash)] = MarketSearchItem(
        appid: appid,
        marketHashName: hash,
        name: text('name'),
        iconUrl: safeIcon ? icon : '',
        type: text('type'),
        rarityColor: RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(color) ? color : '',
      );
    }
    return MarketFavorites(
      items: List.unmodifiable(items.values),
      currency: currency as int?,
      searches: List.unmodifiable(searches),
      info: Map.unmodifiable(info),
      pins: Map.unmodifiable(pins),
    );
  }
}

class MarketFavoritesStore {
  MarketFavoritesStore(this.storage);
  final StorageProvider storage;

  Future<File> _file() async => File(
    p.join(p.dirname(await storage.maFilesDir()), 'market_favorites.json'),
  );

  Future<MarketFavorites> load() async {
    final file = await _file();
    if (!await file.exists()) return const MarketFavorites();
    return MarketFavorites.fromJson(
      jsonDecode(await file.readAsString()) as Map<String, dynamic>,
    );
  }

  Future<void> save(MarketFavorites value) async {
    final file = await _file();
    await file.parent.create(recursive: true);
    await StorageProvider.replaceFileAtomic(
      file.path,
      jsonEncode(value.toJson()),
    );
  }
}

final marketFavoritesStoreProvider = Provider<MarketFavoritesStore>(
  (ref) => MarketFavoritesStore(ref.read(storageProvider)),
);

final marketFavoritesProvider =
    AsyncNotifierProvider<MarketFavoritesNotifier, MarketFavorites>(
      MarketFavoritesNotifier.new,
      // A sync comparison must fail promptly instead of waiting on retries.
      retry: (_, _) => null,
    );

class MarketFavoritesNotifier extends AsyncNotifier<MarketFavorites> {
  Future<void> _writes = Future.value();

  @override
  Future<MarketFavorites> build() =>
      ref.read(marketFavoritesStoreProvider).load();

  Future<void> _update(MarketFavorites Function(MarketFavorites) change) {
    final task = _writes.then((_) async {
      final previous = await future;
      // Local writes and remote imports share the same validation and whitelist.
      final next = MarketFavorites.fromJson(change(previous).toJson());
      await ref.read(marketFavoritesStoreProvider).save(next);
      if (ref.mounted) state = AsyncData(next);
    });
    _writes = task.catchError((_) {});
    return task;
  }

  Future<void> toggle(MarketSearchItem item, {int? currency}) =>
      _update((current) {
        final items = current.contains(item)
            ? current.items
                  .where(
                    (saved) =>
                        saved.appid != item.appid ||
                        saved.marketHashName != item.marketHashName,
                  )
                  .toList()
            : [...current.items, item];
        return current._with(items: items, currency: currency);
      });

  Future<void> setCurrency(int currency) =>
      _update((current) => current._with(currency: currency));

  Future<void> importItems(List<MarketSearchItem> items) => _update((current) {
    final seen = {for (final item in current.items) item.favoriteKey};
    return current._with(
      items: [
        ...current.items,
        for (final item in items)
          if (seen.add(item.favoriteKey)) item,
      ],
    );
  });

  Future<void> togglePin(MarketSearchItem item, String listingId) => _update((
    current,
  ) {
    final key = item.favoriteKey;
    final ids = <String>{...?current.pins[key]};
    if (!ids.remove(listingId)) ids.add(listingId);
    return current._with(
      items: current.contains(item) ? current.items : [...current.items, item],
      pins: {...current.pins, key: ids},
    );
  });

  Future<void> saveSearch(SavedMarketSearch search, MarketFavoriteInfo info) =>
      _update(
        (current) => current._with(
          searches: {...current.searches, search}.toList(),
          info: {...current.info, search: info},
        ),
      );

  Future<void> removeSearch(SavedMarketSearch search) => _update(
    (current) => current._with(searches: [...current.searches]..remove(search)),
  );

  Future<void> edit(Object key, MarketFavoriteInfo info) =>
      _update((current) => current._with(info: {...current.info, key: info}));

  /// Use identities from the visible group, never stale list indices, so a
  /// concurrent sync or a group filter cannot move unrelated favorites.
  Future<void> reorder(List<Object> keys, int from, int to) =>
      _update((current) {
        final positions = {...keys};
        final order = [...keys];
        order.insert(to, order.removeAt(from));
        List<T> move<T>(List<T> entries, Object Function(T) key) {
          final lookup = {for (final entry in entries) key(entry): entry};
          if (!lookup.keys.toSet().containsAll(positions)) return entries;
          var index = 0;
          return [
            for (final entry in entries)
              positions.contains(key(entry)) ? lookup[order[index++]]! : entry,
          ];
        }

        return current._with(
          items: move(current.items, (item) => item.favoriteKey),
          searches: move(current.searches, (search) => search),
        );
      });

  Future<Map<String, dynamic>> exportForSync() async {
    await _writes;
    return (await future).toJson();
  }

  Future<void> applySynced(Map<String, dynamic> value) {
    final parsed = MarketFavorites.fromJson(value);
    return _update((_) => parsed);
  }
}
