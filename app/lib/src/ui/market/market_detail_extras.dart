import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/market_favorites.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/models/market_search.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/protocol/market_activity.dart';
import '../../core/steam_currency.dart';
import '../../services/steam_request_scope.dart';
import 'sell_sheet.dart';

class MarketDetailExtras extends ConsumerStatefulWidget {
  const MarketDetailExtras({
    super.key,
    required this.item,
    required this.currency,
    required this.account,
  });
  final MarketSearchItem item;
  final int currency;
  final SteamGuardAccount account;
  @override
  ConsumerState<MarketDetailExtras> createState() => _ExtrasState();
}

class _ExtrasState extends ConsumerState<MarketDetailExtras> {
  SteamRequestScope? _scope;
  MarketBook? _book;
  MarketSeries? _series;
  List<String> _contents = const [];
  List<MarketOffer> _offers = const [];
  bool _checked = false;

  @override
  void dispose() {
    _scope?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final scope = SteamRequestScope();
    final client = ref.read(marketClientProvider);
    final item = widget.item, account = widget.account;
    setState(() {
      _scope = scope;
      _checked = false;
      _book = null;
      _series = null;
      _contents = const [];
      _offers = const [];
    });
    // One user action, independent results. An unavailable history must not
    // suppress an otherwise valid order book or delay its display.
    Future<void> part<T>(
      Future<T> Function() read,
      void Function(T) save,
    ) async {
      try {
        final value = await scope.run(read);
        if (mounted) setState(() => save(value));
      } catch (_) {
        // Unavailable sections remain empty and can be requested again.
      }
    }

    await Future.wait([
      part(() => client.orderBook(item, account), (b) => _book = b),
      part(() => client.salesSeries(item, account), (v) => _series = v),
      part(
        () async {
          final d = await client.describeItem(item);
          if (!mounted || d.contents.isNotEmpty || d.bucket.isEmpty) {
            return (d.contents, <MarketOffer>[]);
          }
          return (d.contents, await client.offers(item, d.bucket, account));
        },
        (r) {
          _contents = r.$1;
          _offers = r.$2;
        },
      ),
    ]);
    if (mounted) {
      setState(() {
        _scope = null;
        _checked = true;
      });
    }
  }

  Future<void> _pin(String id) async {
    try {
      await ref
          .read(marketFavoritesProvider.notifier)
          .togglePin(widget.item, id);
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

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).extension<AvaTokens>()!;
    final b = _book, s = _series;
    final favorites = _offers.isEmpty
        ? null
        : ref.watch(marketFavoritesProvider).asData?.value;
    String date(int time) => MaterialLocalizations.of(
      context,
    ).formatShortDate(DateTime.fromMillisecondsSinceEpoch(time * 1000));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: _scope == null ? _load : null,
          icon: _scope == null
              ? Icon(_checked ? Icons.refresh : Icons.show_chart)
              : const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
          label: Text(l.marketDepth),
        ),
        if (_checked && b == null && s == null) Text(l.marketPriceUnavailable),
        if (b != null) ...[
          if (b.bid > 0)
            Text(
              '${l.marketBid}  ${formatSteamMoney(b.bid, b.currency)} · ${b.buys}',
            ),
          if (b.ask > 0)
            Text(
              '${l.marketLowest}  ${formatSteamMoney(b.ask, b.currency)} · ${b.sells}',
            ),
        ],
        if (s != null) ...[
          const SizedBox(height: 8),
          Text(
            '${l.marketMedian} · ${formatSteamMoney((s.prices.last * 100).round(), s.currency)}',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: CustomPaint(
              size: const Size(double.infinity, 64),
              painter: MarketSparkline(
                s.prices,
                t.accent,
                t.muted.withValues(alpha: 0.18),
              ),
            ),
          ),
          Text(
            '${date(s.start)} – ${date(s.end)}',
            style: TextStyle(color: t.muted),
          ),
        ],
        if (_contents.isNotEmpty)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l.marketContents),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(_contents.join('\n')),
              ),
            ],
          ),
        if (_offers.isNotEmpty)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l.marketOffers),
            children: [
              for (final offer in _offers)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    [
                      offer.price,
                      if (offer.wear != null)
                        '${l.marketWear} ${offer.wear!.toStringAsFixed(6)}',
                    ].join(' · '),
                  ),
                  subtitle: Text(['#${offer.id}', ...offer.extras].join('\n')),
                  trailing: IconButton(
                    onPressed: () => _pin(offer.id),
                    icon: favorites?.isPinned(widget.item, offer.id) == true
                        ? Icon(Icons.star, color: t.accent)
                        : const Icon(Icons.star_border),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
