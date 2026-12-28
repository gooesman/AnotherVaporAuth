import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/market_favorites.dart';
import '../../app/providers.dart';
import '../../app/responsive.dart';
import '../../app/theme.dart';
import '../../core/models/market_search.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/models/steam_item.dart';
import '../../core/protocol/market_client.dart';
import '../../core/steam_currency.dart';
import '../../services/steam_api_client.dart';
import '../../services/steam_request_scope.dart';
import '../error_text.dart';
import '../widgets/steam_image_provider.dart';
import 'item_market_actions.dart';
import 'market_detail_extras.dart';
import 'market_search_prices.dart';
import 'market_watchlist_import.dart';
import 'sell_sheet.dart' show parsePriceToMinor;

part 'market_watch_controls.dart';

typedef _AccountKey = (int, bool, String?, String?, String?, Object?);
typedef _Query = ({String text, int? appid, int currency, String language});
typedef _PageKey = (_Query, int);

_AccountKey _accountKey(SteamGuardAccount account) => (
  account.steamId,
  account.fromPortable,
  account.accountName,
  account.session.accessToken,
  account.session.refreshToken,
  account.steamId == 0 ? account : null,
);

/// Searches are explicit; saved favorites quote only their visible rows.
class MarketSearchTab extends ConsumerStatefulWidget {
  const MarketSearchTab({
    super.key,
    required this.account,
    required this.active,
    this.reload = 0,
    this.initialCurrency,
  });

  final SteamGuardAccount account;
  final bool active;
  final int reload;
  final int? initialCurrency;

  @override
  ConsumerState<MarketSearchTab> createState() => _MarketSearchTabState();
}

class _MarketSearchTabState extends ConsumerState<MarketSearchTab>
    with WidgetsBindingObserver, AutomaticKeepAliveClientMixin {
  final _text = TextEditingController();
  final _scroll = ScrollController();
  final _cache = <_PageKey, (DateTime, MarketSearchPage)>{};
  late _AccountKey _account;
  late MarketClient _client;
  late MarketSearchPrices _prices;
  String? _locale;
  String? _language;
  int? _currency;
  int? _appid;
  String? _group;
  bool _editing = false;
  MarketSearchFilter _filter = defaultMarketFilter;
  bool _resumePage = false;
  bool? _favoritesMode;
  _Query? _submitted;
  List<MarketSearchItem> _items = const [];
  SteamRequestScope? _scope;
  int _generation = 0;
  int _nextStart = 0;
  bool _hasMore = false;
  bool _loading = false;
  bool _foreground = true;
  Object? _error;
  int? _retryStart;
  _DetailLifetime? _details;
  DialogRoute<void>? _detailRoute;
  NavigatorState? _detailNavigator;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _account = _accountKey(widget.account);
    _client = ref.read(marketClientProvider);
    _prices = _newPrices(_client);
    WidgetsBinding.instance.addObserver(this);
  }

  MarketSearchPrices _newPrices(MarketClient client) => MarketSearchPrices(
    ItemMarketPriceCache(client, now: ref.read(clockProvider), checked: true),
    now: ref.read(clockProvider),
  )..addListener(_quotesChanged);

  void _quotesChanged() {
    if (_filter != defaultMarketFilter && _favoritesMode != true) {
      setState(() {});
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context);
    _currency ??=
        widget.initialCurrency != null &&
            widget.initialCurrency! >= 1 &&
            widget.initialCurrency! <= 32
        ? widget.initialCurrency!
        : locale.languageCode == 'zh'
        ? 23
        : 1;
    final tag = locale.toLanguageTag();
    if (_locale != null &&
        (_locale != tag || _language != _client.api.steamLanguage)) {
      _reset(clearCache: true);
    }
    _locale = tag;
    _language = _client.api.steamLanguage;
  }

  @override
  void didUpdateWidget(MarketSearchTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final account = _accountKey(widget.account);
    if (_account != account || _language != _client.api.steamLanguage) {
      _account = account;
      _language = _client.api.steamLanguage;
      _text.clear();
      _reset(clearCache: true);
    } else if (!widget.active) {
      _cancel();
    } else if (widget.reload != oldWidget.reload) {
      if (_favoritesMode == true) {
        _cancel();
        _prices.cache.clear();
      } else if (_submitted != null) {
        _load(_submitted!, 0, force: true);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final foreground = state == AppLifecycleState.resumed;
    if (!mounted || foreground == _foreground) return;
    setState(() => _foreground = foreground);
    if (!foreground) {
      final pending = _loading;
      _cancel();
      _resumePage = pending;
    } else if (_resumePage) {
      _resumePage = false;
      final query = _submitted;
      if (query != null &&
          _retryStart != null &&
          _current(_generation, query, _client)) {
        _load(query, _retryStart!);
      }
    }
  }

  void _closeDetails() {
    _details?.cancel();
    _details = null;
    final route = _detailRoute;
    final navigator = _detailNavigator;
    _detailRoute = null;
    _detailNavigator = null;
    if (route != null && navigator != null) {
      // Account/tab changes can arrive while the parent is building.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (navigator.mounted && route.isActive) navigator.removeRoute(route);
      });
    }
  }

  void _cancel() {
    _resumePage = false;
    _generation++;
    _scope?.cancel();
    _scope = null;
    _loading = false;
    _prices.reset();
    _closeDetails();
  }

  void _reset({bool clearCache = false}) {
    _cancel();
    _submitted = null;
    _items = const [];
    _nextStart = 0;
    _hasMore = false;
    _error = null;
    _retryStart = null;
    if (clearCache) {
      _cache.clear();
      _prices.clearChanges();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cancel();
    _prices.dispose();
    _cache.clear();
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  bool _current(int generation, _Query query, MarketClient client) =>
      mounted &&
      _foreground &&
      widget.active &&
      generation == _generation &&
      _account == _accountKey(widget.account) &&
      identical(client, ref.read(marketClientProvider)) &&
      client.api.steamLanguage == query.language;

  Future<void> _submit() async {
    if (!widget.active || _text.text.trim().isEmpty) return;
    // Accounts and the shared client's language can also change in place.
    final account = _accountKey(widget.account);
    if (_account != account || _language != _client.api.steamLanguage) {
      _account = account;
      _language = _client.api.steamLanguage;
      _reset(clearCache: true);
    }
    final query = (
      text: _text.text.trim(),
      appid: _appid,
      currency: _currency!,
      language: _client.api.steamLanguage,
    );
    if (_loading && _submitted == query) return;
    FocusScope.of(context).unfocus();
    await _load(query, 0);
  }

  Future<void> _load(_Query query, int start, {bool force = false}) async {
    if (!widget.active || !_foreground || query.text.isEmpty) return;
    if (_loading && !force) return;
    _cancel();
    final generation = _generation;
    final client = _client;
    final scope = SteamRequestScope();
    final key = (query, start);
    final now = ref.read(clockProvider)();
    if (force) {
      _cache.removeWhere((key, _) => key.$1 == query);
      _prices.cache.clear();
    }
    final cached = _cache.remove(key);
    final cachedPage = cached != null && now.isBefore(cached.$1)
        ? cached.$2
        : null;
    if (cachedPage != null) _cache[key] = cached!;
    setState(() {
      _scope = scope;
      _submitted = query;
      _error = null;
      _retryStart = start;
      _loading = true;
      if (start == 0) {
        _items = const [];
        _hasMore = false;
        _nextStart = 0;
      }
    });
    try {
      final MarketSearchPage page =
          cachedPage ??
          await scope.run<MarketSearchPage>(
            () => client.search(
              query: query.text,
              appid: query.appid,
              currency: query.currency,
              start: start,
              count: 20,
            ),
          );
      if (!_current(generation, query, client)) return;
      final unique = <(int, String), MarketSearchItem>{
        if (start > 0)
          for (final item in _items) (item.appid, item.marketHashName): item,
      };
      final previousCount = unique.length;
      for (final item in page.items) {
        unique[(item.appid, item.marketHashName)] = item;
      }
      if (page.start != start ||
          (page.hasMore && page.nextStart <= start) ||
          (start > 0 && page.hasMore && unique.length == previousCount)) {
        throw const FormatException('Market pagination did not advance');
      }
      if (cachedPage == null) {
        _cache[key] = (
          ref.read(clockProvider)().add(const Duration(minutes: 5)),
          page,
        );
        while (_cache.length > 12) {
          _cache.remove(_cache.keys.first);
        }
      }
      setState(() {
        _items = unique.values.toList(growable: false);
        _nextStart = page.nextStart;
        _hasMore = page.hasMore;
        _retryStart = null;
      });
    } catch (error) {
      if (_current(generation, query, client)) {
        setState(() => _error = error);
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() {
          if (!_current(generation, query, client)) {
            _account = _accountKey(widget.account);
            _language = _client.api.steamLanguage;
            _reset(clearCache: true);
          } else {
            _scope = null;
            _loading = false;
          }
        });
      }
    }
  }

  Future<void> _showDetails(MarketSearchItem item) async {
    if (!widget.active || _details != null) return;
    final generation = _generation;
    final query = (
      text: _submitted?.text ?? '',
      appid: _appid,
      currency: _currency!,
      language: _client.api.steamLanguage,
    );
    final client = _client;
    final initialPrice = _prices.quote((
      item.appid,
      item.marketHashName,
      query.currency,
      query.language,
    )).price;
    final lifetime = _DetailLifetime(
      () => _current(generation, query, client),
      _closeDetails,
    );
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => _MarketItemDetails(
        item: item,
        account: widget.account,
        currency: query.currency,
        client: client,
        lifetime: lifetime,
        prices: _prices,
        initialPrice: initialPrice,
        showListingCount: _favoritesMode != true,
      ),
    );
    _details = lifetime;
    _detailRoute = route;
    _detailNavigator = navigator;
    _prices.reset();
    setState(() {});
    await navigator.push(route);
    lifetime.cancel();
    if (identical(_details, lifetime)) {
      _details = null;
      _detailRoute = null;
      _detailNavigator = null;
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    ref.listen(marketClientProvider, (_, client) {
      setState(() {
        _client = client;
        _language = client.api.steamLanguage;
        _reset(clearCache: true);
        _prices.dispose();
        _prices = _newPrices(client);
      });
    });
    ref.listen(marketFavoritesProvider, (previous, next) {
      final saved = next.asData?.value;
      if (saved == null) return;
      setState(() {
        _favoritesMode ??= saved.isNotEmpty;
        if (_favoritesMode == true &&
            !listEquals(
              previous?.asData?.value.items.map((e) => e.favoriteKey).toList(),
              saved.items.map((e) => e.favoriteKey).toList(),
            )) {
          _cancel();
        }
        if (saved.currency != null && saved.currency != _currency) {
          _changeCurrency(saved.currency!);
        }
      });
    });
    final favorites = ref.watch(marketFavoritesProvider);
    final saved = favorites.asData?.value;
    // A provider can already be loaded when entering this page.
    if (_favoritesMode == null && saved != null) {
      _favoritesMode = saved.isNotEmpty;
      _currency = saved.currency ?? _currency;
    }
    final showingFavorites = _favoritesMode == true;
    final groups = {
      for (final entry in saved?.info.values ?? const <MarketFavoriteInfo>[])
        if (entry.group.isNotEmpty) entry.group,
    };
    if (_group != '' && !groups.contains(_group) || groups.isEmpty) {
      _group = null;
    }
    bool inGroup(Object key) =>
        _group == null || (saved?.info[key]?.group ?? '') == _group;
    final searches = showingFavorites
        ? saved?.searches.where(inGroup).toList() ?? const <SavedMarketSearch>[]
        : const <SavedMarketSearch>[];
    final items = showingFavorites
        ? saved?.items.where((item) => inGroup(item.favoriteKey)).toList() ??
              const <MarketSearchItem>[]
        : _prices.filter(
            _items,
            _filter,
            _currency!,
            _client.api.steamLanguage,
          );
    final l = AppLocalizations.of(context);
    final tokens = Theme.of(context).extension<AvaTokens>()!;
    return CustomScrollView(
      key: const ValueKey('market-search-scroll'),
      controller: _scroll,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: context.rSafeInsets(all: 16).copyWith(bottom: 8),
          sliver: SliverToBoxAdapter(child: _form(l, saved, groups)),
        ),
        if (searches.isNotEmpty) ...[
          SliverToBoxAdapter(child: _message(l.marketWatchQueries)),
          SliverPadding(
            padding: context.rSafeInsets(h: 16).copyWith(top: 0, bottom: 0),
            sliver: _rows(searches.length, _editing ? searches : null, (
              context,
              index,
            ) {
              final search = searches[index];
              final info = saved!.info[search];
              return Card(
                key: ValueKey(search),
                margin: EdgeInsets.only(bottom: context.r(8)),
                child: ListTile(
                  leading: _editing
                      ? _handle(l, index)
                      : const Icon(Icons.saved_search),
                  title: Text(
                    _label(search.query, info),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    [
                      if (info?.alias.isNotEmpty == true) search.query,
                      if (info?.group.isNotEmpty == true) info!.group,
                      _games[search.appid] ??
                          (search.appid == null
                              ? l.marketSearchAllGames
                              : 'App ${search.appid}'),
                      steamCurrencyCode(search.currency),
                      if (search.filter != defaultMarketFilter)
                        _summary(l, search.filter),
                    ].join(' · '),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: _editing
                      ? () => _edit(search, search.query)
                      : () => _openSearch(search),
                  onLongPress: () => _edit(search, search.query),
                  trailing: _editing
                      ? _editButton(l, search, search.query)
                      : IconButton(
                          tooltip: l.marketFavoriteRemove,
                          icon: const Icon(Icons.star_rounded),
                          onPressed: () => _write(_store.removeSearch(search)),
                        ),
                ),
              );
            }),
          ),
        ],
        if (showingFavorites && items.isEmpty && searches.isEmpty)
          SliverToBoxAdapter(child: _message(l.marketFavoriteEmpty))
        else if (!showingFavorites && _submitted == null)
          SliverToBoxAdapter(child: _message(l.marketSearchEmpty))
        else if (!showingFavorites &&
            !_loading &&
            _error == null &&
            _retryStart == null &&
            items.isEmpty)
          SliverToBoxAdapter(child: _message(l.marketSearchNoResults)),
        SliverPadding(
          padding: context.rSafeInsets(h: 16).copyWith(top: 0, bottom: 0),
          sliver: _rows(
            items.length,
            showingFavorites && _editing
                ? [for (final item in items) item.favoriteKey]
                : null,
            (context, index) {
              final item = items[index];
              final info = showingFavorites
                  ? saved?.info[item.favoriteKey]
                  : null;
              final editing = showingFavorites && _editing;
              final change = _prices.change((
                item.appid,
                item.marketHashName,
                _currency!,
                _client.api.steamLanguage,
              ));
              return Card(
                key: ValueKey(
                  'market-result-${item.appid}-${item.marketHashName}',
                ),
                margin: EdgeInsets.only(bottom: context.r(8)),
                child: ListTile(
                  contentPadding: context.rInsets(all: 12),
                  leading: editing
                      ? _handle(l, index)
                      : MarketThumbnail(item: item, size: context.r(48)),
                  title: Text(
                    _label(item.name, info),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (info?.group.isNotEmpty == true)
                        Text(
                          info!.group,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (info?.alias.isNotEmpty == true)
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (item.type.isNotEmpty)
                        Text(
                          item.type,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      VisibleMarketPrice(
                        item: item,
                        prices: _prices,
                        currency: _currency!,
                        language: _client.api.steamLanguage,
                        quoteWithoutListingCount: showingFavorites,
                        active:
                            widget.active && _foreground && _details == null,
                      ),
                      if (!showingFavorites)
                        Text(l.marketSearchListings(item.listingCount)),
                      if (!showingFavorites &&
                          _isTrend(_filter.sort) &&
                          change != null)
                        Text(
                          '${change > 0 ? '+' : ''}${(change * 100).toStringAsFixed(2)}%',
                        ),
                    ],
                  ),
                  onTap: editing
                      ? () => _edit(item.favoriteKey, item.name)
                      : () => _showDetails(item),
                  onLongPress: showingFavorites
                      ? () => _edit(item.favoriteKey, item.name)
                      : null,
                  trailing: editing
                      ? _editButton(l, item.favoriteKey, item.name)
                      : IconButton(
                          key: ValueKey(
                            'market-favorite-${item.appid}-${item.marketHashName}',
                          ),
                          tooltip: saved?.contains(item) == true
                              ? l.marketFavoriteRemove
                              : l.marketFavoriteAdd,
                          onPressed: saved == null
                              ? null
                              : () => _write(
                                  _store.toggle(item, currency: _currency),
                                ),
                          icon: Icon(
                            saved?.contains(item) == true
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                          ),
                        ),
                ),
              );
            },
          ),
        ),
        SliverPadding(
          padding: context.rSafeInsets(all: 16).copyWith(top: 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              children: [
                if (_loading || (showingFavorites && favorites.isLoading))
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      key: ValueKey('market-search-loading'),
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                if (favorites.hasError) ...[
                  _message(l.marketFavoriteSaveFailed),
                  TextButton(
                    onPressed: () => ref.invalidate(marketFavoritesProvider),
                    child: Text(l.commonRetry),
                  ),
                ],
                if (!showingFavorites && _error != null)
                  _message(_searchError(l, _error!)),
                if (!showingFavorites &&
                    !_loading &&
                    _submitted != null &&
                    (_hasMore || _retryStart != null))
                  TextButton(
                    key: const ValueKey('market-search-more'),
                    onPressed: widget.active
                        ? () => _load(_submitted!, _retryStart ?? _nextStart)
                        : null,
                    child: Text(
                      _retryStart != null ? l.commonRetry : l.marketSearchMore,
                    ),
                  ),
                if (showingFavorites || _submitted != null)
                  Text(
                    l.marketSearchPriceNote,
                    style: TextStyle(color: tokens.muted),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _message(String text) => Padding(
    padding: context.rInsets(all: 16),
    child: Text(text, textAlign: TextAlign.center),
  );

  MarketFavoritesNotifier get _store =>
      ref.read(marketFavoritesProvider.notifier);

  Future<void> _write(Future<void> operation) async {
    try {
      await operation;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).marketFavoriteSaveFailed,
            ),
          ),
        );
      }
    }
  }

  void _changeCurrency(int value) {
    _currency = value;
    _filter = (min: null, max: null, sort: _filter.sort);
    final submitted = _submitted;
    if (submitted != null && _items.isNotEmpty) {
      _cancel();
      _submitted = (
        text: submitted.text,
        appid: submitted.appid,
        currency: value,
        language: submitted.language,
      );
    } else {
      _reset();
    }
  }

  Future<void> _saveCurrency(int value) async {
    setState(() => _changeCurrency(value));
    await _write(_store.setCurrency(value));
  }

  void _openSearch(SavedMarketSearch search) {
    if (!widget.active || !_foreground) return;
    final changed = search.currency != _currency;
    setState(() {
      _reset();
      _favoritesMode = false;
      _text.text = search.query;
      _appid = search.appid;
      _currency = search.currency;
      _filter = search.filter;
      if (_scroll.hasClients) _scroll.jumpTo(0);
    });
    if (changed) _write(_store.setCurrency(search.currency));
    _submit();
  }

  Widget _rows(int count, List<Object>? keys, IndexedWidgetBuilder builder) {
    if (keys == null) {
      return SliverList.builder(itemCount: count, itemBuilder: builder);
    }
    return SliverReorderableList(
      itemCount: count,
      itemBuilder: builder,
      onReorderItem: (from, to) {
        if (from != to) _write(_store.reorder(keys, from, to));
      },
      proxyDecorator: (child, _, _) =>
          Material(color: Colors.transparent, child: child),
    );
  }

  Widget _handle(AppLocalizations l, int index) => ReorderableDragStartListener(
    index: index,
    child: Container(
      width: 44,
      height: 44,
      color: Colors.transparent,
      child: Icon(Icons.drag_indicator, semanticLabel: l.marketWatchReorder),
    ),
  );

  Widget _editButton(AppLocalizations l, Object key, String title) =>
      IconButton(
        tooltip: l.marketWatchEdit,
        onPressed: () => _edit(key, title),
        icon: const Icon(Icons.edit_outlined),
      );

  Future<void> _edit(Object key, String title, {bool saving = false}) async {
    final saved = ref.read(marketFavoritesProvider).asData?.value;
    if (saved == null) return;
    final info = await _favoriteDialog(context, title, saved.info[key], saving);
    if (!mounted || info == null) return;
    await _write(
      saving
          ? _store.saveSearch(key as SavedMarketSearch, info)
          : _store.edit(key, info),
    );
  }

  Widget _form(AppLocalizations l, MarketFavorites? saved, Set<String> groups) {
    final game = DropdownButtonFormField<int>(
      key: const ValueKey('market-search-game'),
      initialValue: _appid ?? 0,
      isExpanded: true,
      decoration: InputDecoration(labelText: l.marketSearchGame),
      items: [
        DropdownMenuItem(value: 0, child: Text(l.marketSearchAllGames)),
        for (final game in _games.entries)
          DropdownMenuItem(value: game.key, child: Text(game.value)),
        if (_appid != null && !_games.containsKey(_appid))
          DropdownMenuItem(value: _appid, child: Text('App $_appid')),
      ],
      onChanged: (value) => setState(() {
        _appid = value == 0 ? null : value;
        _reset();
      }),
    );
    final currency = DropdownButtonFormField<int>(
      key: const ValueKey('market-search-currency'),
      initialValue: _currency,
      isExpanded: true,
      decoration: InputDecoration(labelText: l.marketSearchCurrency),
      items: [
        for (var currency = 1; currency <= 32; currency++)
          DropdownMenuItem(
            value: currency,
            child: Text(steamCurrencyCode(currency)),
          ),
      ],
      onChanged: (value) => _saveCurrency(value!),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(
              value: true,
              label: Text(l.marketFavoriteTitle),
              icon: const Icon(Icons.star_border_rounded),
            ),
            ButtonSegment(
              value: false,
              label: Text(l.marketFavoriteSearch),
              icon: const Icon(Icons.search),
            ),
          ],
          selected: {_favoritesMode == true},
          onSelectionChanged: (value) => setState(() {
            _cancel();
            _favoritesMode = value.single;
            _editing = false;
            if (_scroll.hasClients) _scroll.jumpTo(0);
          }),
        ),
        const SizedBox(height: 12),
        KeyedSubtree(
          key: ValueKey('market-currency-$_currency'),
          child: _favoritesMode == true
              ? currency
              : LayoutBuilder(
                  builder: (context, constraints) => constraints.maxWidth < 500
                      ? Column(
                          children: [
                            game,
                            const SizedBox(height: 12),
                            currency,
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(child: game),
                            const SizedBox(width: 12),
                            SizedBox(width: 180, child: currency),
                          ],
                        ),
                ),
        ),
        if (_favoritesMode == true) ...[
          Wrap(
            alignment: WrapAlignment.end,
            children: [
              MarketWatchlistImport(account: widget.account),
              if (saved?.isNotEmpty == true)
                TextButton.icon(
                  key: const ValueKey('market-watch-edit'),
                  icon: Icon(_editing ? Icons.done : Icons.edit_outlined),
                  label: Text(_editing ? l.commonOk : l.marketWatchEdit),
                  onPressed: () => setState(() => _editing = !_editing),
                ),
            ],
          ),
          if (groups.isNotEmpty)
            DropdownButton<String>(
              key: const ValueKey('market-watch-group-filter'),
              value: _group,
              hint: Text(l.marketWatchGroups),
              isExpanded: true,
              items: [
                DropdownMenuItem(child: Text(l.marketWatchGroups)),
                DropdownMenuItem(
                  value: '',
                  child: Text(l.marketWatchUngrouped),
                ),
                for (final group in groups)
                  DropdownMenuItem(
                    value: group,
                    child: Text(group, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (value) => setState(() => _group = value),
            ),
        ] else ...[
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('market-search-query'),
            controller: _text,
            decoration: InputDecoration(
              labelText: l.marketSearchHint,
              prefixIcon: const Icon(Icons.search),
            ),
            textInputAction: TextInputAction.search,
            onChanged: (_) => setState(_reset),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            children: [
              IconButton(
                key: const ValueKey('market-watch-filter'),
                tooltip: l.marketWatchFilters,
                icon: const Icon(Icons.tune),
                isSelected: _filter != defaultMarketFilter,
                onPressed: () async {
                  final currency = _currency!;
                  final result = await _filterDialog(
                    context,
                    _filter,
                    currency,
                  );
                  if (mounted && result != null && currency == _currency) {
                    setState(() => _filter = result);
                  }
                },
              ),
              IconButton(
                key: const ValueKey('market-watch-save'),
                tooltip: l.marketWatchSave,
                icon: const Icon(Icons.bookmark_add_outlined),
                onPressed: saved == null || _text.text.trim().isEmpty
                    ? null
                    : () {
                        final query = _text.text.trim();
                        _edit(
                          (
                            query: query,
                            appid: _appid,
                            currency: _currency!,
                            filter: _filter,
                          ),
                          query,
                          saving: true,
                        );
                      },
              ),
              FilledButton.icon(
                key: const ValueKey('market-search-submit'),
                onPressed:
                    widget.active && !_loading && _text.text.trim().isNotEmpty
                    ? _submit
                    : null,
                icon: const Icon(Icons.search),
                label: Text(l.marketSearchButton),
              ),
            ],
          ),
          if (_filter != defaultMarketFilter)
            InputChip(
              label: Text(
                _summary(l, _filter),
                overflow: TextOverflow.ellipsis,
              ),
              onDeleted: () => setState(() => _filter = defaultMarketFilter),
            ),
          if (_isTrend(_filter.sort))
            Text(
              l.marketWatchTrendNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ],
    );
  }
}

String _searchError(AppLocalizations l, Object error) {
  if (error is SteamApiException) {
    return error.httpStatus == 429 || error.eresult == 84
        ? l.marketSearchRateLimited
        : l.marketSearchUnavailable;
  }
  if (error is FormatException) return l.marketSearchUnavailable;
  return describeError(l, error);
}

/// Sliver builders also create offscreen cache children. Check actual viewport
/// intersection after layout, so these children never prefetch market quotes.
class VisibleMarketPrice extends StatefulWidget {
  const VisibleMarketPrice({
    super.key,
    required this.item,
    required this.prices,
    required this.currency,
    required this.language,
    required this.active,
    this.quoteWithoutListingCount = false,
  });
  final MarketSearchItem item;
  final MarketSearchPrices prices;
  final int currency;
  final String language;
  final bool active;
  final bool quoteWithoutListingCount;

  @override
  State<VisibleMarketPrice> createState() => _VisibleMarketPriceState();
}

class _VisibleMarketPriceState extends State<VisibleMarketPrice> {
  final _owner = Object();
  final _positions = <ScrollPosition>{};
  bool _scheduled = false;
  bool _inViewport = false;

  MarketSearchPriceKey get _key => (
    widget.item.appid,
    widget.item.marketHashName,
    widget.currency,
    widget.language,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A resizable dashboard card adds its own viewport inside the page.
    Scrollable.maybeOf(context);
    final positions = <ScrollPosition>{};
    context.visitAncestorElements((element) {
      if (element is StatefulElement && element.state is ScrollableState) {
        positions.add((element.state as ScrollableState).position);
      }
      return true;
    });
    for (final position in _positions.difference(positions)) {
      position.removeListener(_schedule);
    }
    for (final position in positions.difference(_positions)) {
      position.addListener(_schedule);
    }
    _positions
      ..clear()
      ..addAll(positions);
    _schedule();
  }

  @override
  void didUpdateWidget(VisibleMarketPrice oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.prices != widget.prices) {
      oldWidget.prices.visible(_owner, null);
    }
    _schedule();
  }

  void _schedule() {
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!mounted) return;
      final box = context.findRenderObject();
      var visible = false;
      if (widget.active &&
          (widget.quoteWithoutListingCount || widget.item.listingCount > 0) &&
          box is RenderBox &&
          box.hasSize &&
          box.attached) {
        var visibleRect = MatrixUtils.transformRect(
          box.getTransformTo(null),
          Offset.zero & box.size,
        );
        var foundViewport = false;
        RenderObject? ancestor = box.parent;
        while (ancestor != null) {
          if (ancestor is RenderAbstractViewport && ancestor is RenderBox) {
            foundViewport = true;
            final viewport = ancestor as RenderBox;
            if (!viewport.hasSize || !viewport.attached) break;
            visibleRect = visibleRect.intersect(
              MatrixUtils.transformRect(
                viewport.getTransformTo(null),
                Offset.zero & viewport.size,
              ),
            );
            if (visibleRect.isEmpty) break;
          }
          ancestor = ancestor.parent;
        }
        visible = foundViewport && ancestor == null && !visibleRect.isEmpty;
      }
      widget.prices.visible(_owner, visible ? _key : null);
      if (_inViewport != visible) setState(() => _inViewport = visible);
    });
  }

  @override
  void dispose() {
    for (final position in _positions) {
      position.removeListener(_schedule);
    }
    widget.prices.visible(_owner, null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: widget.prices,
    builder: (context, _) {
      _schedule();
      final l = AppLocalizations.of(context);
      final quote = widget.prices.quote(_key);
      final price = quote.price?.lowest?.trim();
      if (quote.loading &&
          widget.active &&
          _inViewport &&
          (widget.quoteWithoutListingCount || widget.item.listingCount > 0)) {
        return Row(
          children: [
            const SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(strokeWidth: 1.5),
            ),
            const SizedBox(width: 8),
            Text(steamCurrencyCode(widget.currency)),
          ],
        );
      }
      if (price?.isNotEmpty == true) {
        return Text(
          price!,
          style: TextStyle(
            color: Theme.of(context).extension<AvaTokens>()!.accent,
          ),
        );
      }
      return Row(
        children: [
          Expanded(
            child: Text(
              quote.error == null
                  ? l.marketSearchPriceUnavailable
                  : _searchError(l, quote.error!),
            ),
          ),
          IconButton(
            tooltip: l.commonRetry,
            onPressed: () => widget.prices.retry(_key),
            icon: const Icon(Icons.refresh, size: 18),
          ),
        ],
      );
    },
  );
}

class MarketThumbnail extends StatelessWidget {
  const MarketThumbnail({super.key, required this.item, required this.size});
  final MarketSearchItem item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AvaTokens>()!;
    final hex = item.rarityColor.replaceFirst('#', '');
    final rgb = RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(hex)
        ? int.tryParse(hex, radix: 16)
        : null;
    final color = rgb == null ? null : Color(0xff000000 | rgb);
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color?.withValues(alpha: 0.06) ?? t.panel2,
        border: Border.all(
          color: color?.withValues(alpha: 0.5) ?? t.borderColor,
        ),
        borderRadius: BorderRadius.circular(t.radiusSm),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(t.radiusSm),
        child: item.iconUrl.isEmpty
            ? const Icon(Icons.inventory_2_outlined)
            : Image(
                image: steamThumbnailProvider(
                  item.iconUrl,
                  logicalSize: Size.square(size),
                  devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
                ),
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.inventory_2_outlined),
              ),
      ),
    );
  }
}

class _DetailLifetime {
  _DetailLifetime(this.isCurrent, this.onInvalid);
  final bool Function() isCurrent;
  final VoidCallback onInvalid;
  bool _cancelled = false;
  SteamRequestScope? scope;
  bool get valid {
    if (_cancelled) return false;
    if (isCurrent()) return true;
    cancel();
    onInvalid();
    return false;
  }

  void cancel() {
    _cancelled = true;
    scope?.cancel();
    scope = null;
  }
}

class _MarketItemDetails extends ConsumerStatefulWidget {
  const _MarketItemDetails({
    required this.item,
    required this.account,
    required this.currency,
    required this.client,
    required this.lifetime,
    required this.prices,
    this.initialPrice,
    this.showListingCount = true,
  });
  final MarketSearchItem item;
  final SteamGuardAccount account;
  final int currency;
  final MarketClient client;
  final _DetailLifetime lifetime;
  final MarketSearchPrices prices;
  final MarketPrice? initialPrice;
  final bool showListingCount;

  @override
  ConsumerState<_MarketItemDetails> createState() => _MarketItemDetailsState();
}

class _MarketItemDetailsState extends ConsumerState<_MarketItemDetails> {
  bool _loading = false;
  bool _opening = false;
  bool _checked = false;
  MarketPrice? _price;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _price = widget.initialPrice;
    _checked = _price != null;
    final hasQuote =
        _price?.lowest?.trim().isNotEmpty == true ||
        _price?.median?.trim().isNotEmpty == true;
    if (!hasQuote) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.lifetime.valid) _refresh(invalidateCache: false);
      });
    }
  }

  @override
  void dispose() {
    widget.lifetime.cancel();
    super.dispose();
  }

  Future<void> _refresh({bool invalidateCache = true}) async {
    if (_loading || !widget.lifetime.valid) return;
    final scope = SteamRequestScope();
    widget.lifetime.scope = scope;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (invalidateCache) {
        widget.prices.cache.invalidate(
          widget.item.appid,
          widget.item.marketHashName,
          widget.currency,
        );
      }
      final price = await scope.run(
        () => widget.prices.cache.lookup(
          widget.item.appid,
          widget.item.marketHashName,
          widget.currency,
        ),
      );
      if (mounted && widget.lifetime.valid) {
        widget.prices.record((
          widget.item.appid,
          widget.item.marketHashName,
          widget.currency,
          widget.client.api.steamLanguage,
        ), price);
        setState(() {
          _price = price;
          _checked = true;
        });
      }
    } catch (error) {
      if (mounted && widget.lifetime.valid) setState(() => _error = error);
    } finally {
      if (mounted && widget.lifetime.valid) setState(() => _loading = false);
      if (identical(widget.lifetime.scope, scope)) widget.lifetime.scope = null;
    }
  }

  Future<void> _open() async {
    if (_opening || !widget.lifetime.valid) return;
    setState(() => _opening = true);
    var opened = false;
    try {
      opened = await ref.read(itemMarketLauncherProvider)(
        Uri(
          scheme: 'https',
          host: 'steamcommunity.com',
          pathSegments: [
            'market',
            'listings',
            '${widget.item.appid}',
            widget.item.marketHashName,
          ],
        ),
      );
    } catch (_) {}
    if (!mounted || !widget.lifetime.valid) return;
    setState(() => _opening = false);
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).itemMarketOpenFailed),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).extension<AvaTokens>()!;
    final lowest = _price?.lowest?.trim();
    final median = _price?.median?.trim();
    return AlertDialog(
      key: const ValueKey('market-search-details'),
      title: Text(widget.item.name),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          padding: context.rSafeInsets(all: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              MarketThumbnail(item: widget.item, size: context.r(96)),
              const SizedBox(height: 12),
              if (widget.item.type.isNotEmpty) Text(widget.item.type),
              Text(
                l.marketSearchRequestedCurrency(
                  steamCurrencyCode(widget.currency),
                ),
              ),
              if (widget.showListingCount)
                Text(l.marketSearchListings(widget.item.listingCount)),
              const SizedBox(height: 12),
              if (_loading) const LinearProgressIndicator(),
              if (lowest?.isNotEmpty == true)
                Text('${l.marketLowest}: $lowest'),
              if (median?.isNotEmpty == true)
                Text('${l.marketMedian}: $median'),
              if (_checked &&
                  lowest?.isNotEmpty != true &&
                  median?.isNotEmpty != true)
                Text(l.marketSearchPriceUnavailable),
              if (_price?.volume != null)
                Text('${l.itemMarketVolume}: ${_price!.volume}'),
              if (_error != null) Text(_searchError(l, _error!)),
              TextButton.icon(
                key: const ValueKey('market-search-refresh-price'),
                onPressed: _loading ? null : _refresh,
                icon: const Icon(Icons.refresh),
                label: Text(l.marketSearchRefreshPrice),
              ),
              Text(l.marketSearchPriceNote, style: TextStyle(color: t.muted)),
              MarketDetailExtras(
                item: widget.item,
                currency: widget.currency,
                account: widget.account,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _opening ? null : _open,
          child: Text(l.itemMarketOpen),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.commonClose),
        ),
      ],
    );
  }
}
