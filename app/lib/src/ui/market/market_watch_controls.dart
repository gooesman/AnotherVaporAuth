part of 'market_search_tab.dart';

const _games = {
  730: 'Counter-Strike 2',
  570: 'Dota 2',
  753: 'Steam',
  440: 'Team Fortress 2',
};

String _label(String title, MarketFavoriteInfo? info) =>
    info != null && info.alias.isNotEmpty ? info.alias : title;

bool _isTrend(MarketSearchSort sort) =>
    sort == MarketSearchSort.rise || sort == MarketSearchSort.drop;

String _sortName(AppLocalizations l, MarketSearchSort sort) => switch (sort) {
  MarketSearchSort.steam => l.marketWatchDefault,
  MarketSearchSort.priceAsc => l.marketWatchPriceAsc,
  MarketSearchSort.priceDesc => l.marketWatchPriceDesc,
  MarketSearchSort.rise => l.marketWatchTrendUp,
  MarketSearchSort.drop => l.marketWatchTrendDown,
};

String _amount(int? cents) =>
    cents == null ? '' : (cents / 100).toStringAsFixed(2);

String _summary(AppLocalizations l, MarketSearchFilter filter) => [
  if (filter.min != null) '≥ ${_amount(filter.min)}',
  if (filter.max != null) '≤ ${_amount(filter.max)}',
  if (filter.sort != MarketSearchSort.steam) _sortName(l, filter.sort),
].join(' · ');

Future<MarketFavoriteInfo?> _favoriteDialog(
  BuildContext context,
  String title,
  MarketFavoriteInfo? initial,
  bool saving,
) {
  final l = AppLocalizations.of(context);
  var alias = initial?.alias ?? '';
  var group = initial?.group ?? '';
  return showDialog<MarketFavoriteInfo>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(saving ? l.marketWatchSave : l.marketWatchEdit),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 16),
          TextFormField(
            key: const ValueKey('market-watch-alias'),
            initialValue: alias,
            decoration: InputDecoration(
              labelText: l.marketWatchAlias,
              hintText: title,
            ),
            maxLength: 100,
            onChanged: (value) => alias = value,
          ),
          TextFormField(
            key: const ValueKey('market-watch-group'),
            initialValue: group,
            decoration: InputDecoration(labelText: l.marketWatchGroup),
            maxLength: 100,
            onChanged: (value) => group = value,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, (
            alias: alias.trim(),
            group: group.trim(),
          )),
          child: Text(l.commonOk),
        ),
      ],
    ),
  );
}

Future<MarketSearchFilter?> _filterDialog(
  BuildContext context,
  MarketSearchFilter initial,
  int currency,
) {
  final l = AppLocalizations.of(context);
  var sort = initial.sort;
  var low = _amount(initial.min);
  var high = _amount(initial.max);
  var invalid = false;
  int? parse(String text) => RegExp(r'^0+(?:[.,]0{0,2})?$').hasMatch(text)
      ? 0
      : parsePriceToMinor(text);
  return showDialog<MarketSearchFilter>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, update) => AlertDialog(
        scrollable: true,
        title: Text('${l.marketWatchFilters} · ${steamCurrencyCode(currency)}'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.marketWatchScope),
              if (_isTrend(sort)) Text(l.marketWatchTrendNote),
              const SizedBox(height: 16),
              DropdownButtonFormField<MarketSearchSort>(
                key: const ValueKey('market-watch-sort'),
                decoration: InputDecoration(labelText: l.marketWatchSort),
                isExpanded: true,
                initialValue: sort,
                items: [
                  for (final value in MarketSearchSort.values)
                    DropdownMenuItem(
                      value: value,
                      child: Text(
                        _sortName(l, value),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (value) => update(() => sort = value!),
              ),
              for (final first in [true, false]) ...[
                const SizedBox(height: 12),
                TextFormField(
                  key: ValueKey(
                    first ? 'market-watch-min' : 'market-watch-max',
                  ),
                  initialValue: first ? low : high,
                  decoration: InputDecoration(
                    labelText: first ? l.marketWatchMin : l.marketWatchMax,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (value) =>
                      first ? low = value.trim() : high = value.trim(),
                ),
              ],
              if (invalid)
                Text(
                  l.marketWatchRangeError,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, defaultMarketFilter),
            child: Text(l.commonClear),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.commonCancel),
          ),
          FilledButton(
            onPressed: () {
              final min = parse(low);
              final max = parse(high);
              if (low.isNotEmpty && min == null ||
                  high.isNotEmpty && max == null ||
                  min != null && max != null && min > max) {
                update(() => invalid = true);
                return;
              }
              Navigator.pop(context, (min: min, max: max, sort: sort));
            },
            child: Text(l.commonOk),
          ),
        ],
      ),
    ),
  );
}
