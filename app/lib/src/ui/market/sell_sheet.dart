import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/providers.dart';
import '../../app/responsive.dart';
import '../../app/theme.dart';
import '../../core/market_fees.dart';
import '../../core/models/confirmation.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/models/steam_item.dart';
import '../../core/protocol/confirmations_client.dart';
import '../../core/protocol/market_client.dart';
import '../../core/steam_currency.dart';
import '../../services/steam_api_client.dart';
import '../dashboard_loader_provider.dart';
import '../error_text.dart';

/// Match only the listing IDs in successful mobile sell responses. A new
/// confirmation alone could be from a concurrent sale on another device.
@visibleForTesting
List<Confirmation> newMarketConfirmations(
  List<Confirmation> before,
  List<Confirmation> latest,
  List<String> mobileListingIds,
) {
  Set<String> unique(Iterable<String> values) {
    final seen = <String>{};
    final duplicates = <String>{};
    for (final id in values) {
      if (!seen.add(id)) duplicates.add(id);
    }
    return seen..removeAll(duplicates);
  }

  final expected = unique(mobileListingIds)
    ..removeAll(before.map((c) => c.creatorId));
  final creators = unique(latest.map((c) => c.creatorId));
  final ids = unique(latest.map((c) => c.id))
    ..removeAll(before.map((c) => c.id));
  return latest
      .where(
        (c) =>
            c.type == ConfirmationType.marketListing &&
            expected.contains(c.creatorId) &&
            creators.contains(c.creatorId) &&
            ids.contains(c.id) &&
            SellResult.validId(c.creatorId) &&
            SellResult.validId(c.id) &&
            SellResult.validId(c.nonce),
      )
      .toList();
}

/// Parses a user-entered price into wallet minor units. Either '.' or ',' is
/// accepted as the decimal separator. Returns null for empty/ambiguous input:
/// mixed separators ('1.234,56'), a repeated separator ('1,234,567'), or a
/// separator followed by 3+ digits ('1,234', '1.234' — thousands-looking;
/// prices carry at most 2 decimals). Ambiguity must surface an error, never a
/// silently mispriced listing.
int? parsePriceToMinor(String s) {
  final match = RegExp(r'^(\d*)(?:[.,](\d{0,2}))?$').firstMatch(s.trim());
  if (match == null) return null;
  final fraction = (match[2] ?? '').padRight(2, '0');
  final minor = int.tryParse('${match[1]}$fraction');
  return minor != null && minor > 0 && minor <= 0x7fffffff ? minor : null;
}

/// True only when the whole batch for this listing was actually approved.
@visibleForTesting
bool autoConfirmSucceeded(BatchResult r, int expected) =>
    expected > 0 && r.failed == 0 && r.ok == expected;

/// Bottom sheet to list an inventory item for sale: market price + trend,
/// two linked price fields (you receive ⇄ buyer pays) computed with Steam's
/// live fees, and an optional auto-confirm. Pops `true` once a listing is made.
class SellSheet extends ConsumerStatefulWidget {
  final SteamGuardAccount account;
  final InventoryItem item;
  final List<String> assetIds; // all identical copies available to list
  final WalletInfo wallet;
  const SellSheet({
    super.key,
    required this.account,
    required this.item,
    required this.assetIds,
    required this.wallet,
  });

  @override
  ConsumerState<SellSheet> createState() => _SellSheetState();
}

class _SellSheetState extends ConsumerState<SellSheet> {
  final _receive = TextEditingController();
  final _buyer = TextEditingController();
  MarketFees? _fees;
  FeeBreakdown? _quote;
  bool _loadingFees = true;
  bool _feesAuthExpired = false;

  MarketPrice? _price;
  List<double> _history = const [];
  bool _loadingPrice = true;
  bool _busy = false;
  late bool _autoConfirm;
  int _quantity = 1;
  String? _error;

  @override
  void initState() {
    super.initState();
    _autoConfirm =
        ref
            .read(appControllerProvider)
            .value
            ?.store
            .manifest
            .autoConfirmMarketTransactions ??
        false;
    _loadFees();
    _load();
  }

  @override
  void dispose() {
    _receive.dispose();
    _buyer.dispose();
    super.dispose();
  }

  Future<void> _loadFees() async {
    try {
      final fees = await ref
          .read(marketClientProvider)
          .feeStructure(widget.account, widget.item.appid, widget.wallet);
      if (mounted) setState(() => _fees = fees);
    } on CommunityAuthException {
      if (mounted) setState(() => _feesAuthExpired = true);
    } catch (_) {
      // Keep price entry disabled until we know both rates and caps.
    } finally {
      if (mounted) setState(() => _loadingFees = false);
    }
  }

  Future<void> _load() async {
    try {
      final market = ref.read(marketClientProvider);
      final p = await market.priceOverview(
        widget.item.appid,
        widget.item.marketHashName,
        widget.wallet.currency,
      );
      final h = await market.priceHistory(
        widget.account,
        widget.item.appid,
        widget.item.marketHashName,
      );
      if (!mounted) return;
      setState(() {
        _price = p;
        _history = h;
        _loadingPrice = false;
      });
    } catch (_) {
      // Price data is advisory — fall through to "price unavailable" instead
      // of leaving the progress bar stuck.
      if (mounted) setState(() => _loadingPrice = false);
    }
  }

  String _fromMinor(int m) => (m / 100).toStringAsFixed(2);

  void _priceChanged(String value, {required bool buyer}) {
    final minor = parsePriceToMinor(value);
    final quote = minor == null
        ? null
        : buyer
        ? _fees?.quoteFromTotal(minor)
        : _fees?.quoteFromReceive(minor);
    final other = buyer ? _receive : _buyer;
    other.text = quote == null
        ? ''
        : _fromMinor(buyer ? quote.receive : quote.buyerPays);
    final l = AppLocalizations.of(context);
    setState(() {
      _quote = quote;
      _error = value.isEmpty || quote != null
          ? null
          : minor == null
          ? l.marketInvalidPrice
          : l.marketInexactPrice;
    });
  }

  Future<void> _list() async {
    final l = AppLocalizations.of(context);
    final quote = _quote;
    if (quote == null || _busy) return;
    final account = widget.account;
    final ids = widget.assetIds.take(_quantity).toSet();
    final autoConfirm = _autoConfirm;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final market = ref.read(marketClientProvider);
      final dashboard = ref.read(accountDashboardLoaderProvider);
      final confirmations = ref.read(confirmationsClientProvider);

      // Snapshot the market-listing confirmations that already exist BEFORE we
      // create ours, so auto-confirm only ever approves the listing(s) made
      // here — never a pending market confirmation the user set up elsewhere.
      // If this fetch fails we can't tell old from new, so we skip auto-confirm
      // entirely (safer than risking approving something unintended).
      List<Confirmation>? before;
      if (autoConfirm) {
        try {
          before = await confirmations.fetch(widget.account);
        } catch (_) {
          // The listing can still proceed with manual confirmation.
        }
        if (!mounted) return;
      }

      var listed = 0;
      var pending = 0;
      final mobileListingIds = <String>[];
      var authExpired = false;
      var consecFails = 0;
      String? failMsg;
      for (final assetId in ids) {
        // One asset failing must not abandon the rest of the batch — but a
        // stale session fails every remaining asset identically, and three
        // straight hard failures with no success in between mean the batch
        // is doomed (network down, Steam erroring): both break out instead
        // of serially timing out on every remaining asset.
        try {
          final r = await market.sell(
            account,
            widget.item,
            quote.receive,
            assetId: assetId,
          );
          if (r.success) {
            if (listed == 0) dashboard.invalidateListings(account);
            listed++;
            consecFails = 0;
            if (r.requiresConfirmation) {
              pending++;
              if (r.mobileListingId case final id?) mobileListingIds.add(id);
            }
          } else {
            failMsg = r.message;
          }
        } on CommunityAuthException {
          // Mid-batch expiry must not discard the partial-success
          // accounting: assets already listed are live and need reporting.
          authExpired = true;
          break;
        } on SteamApiException catch (e) {
          failMsg = e.message.isNotEmpty ? e.message : '$e';
          if (++consecFails >= 3) break;
        }
      }
      if (!mounted) return;
      if (listed == 0) {
        setState(() {
          _busy = false;
          _error = authExpired ? l.sessionExpired : (failMsg ?? l.commonError);
        });
        return;
      }
      // Auto-confirm only the confirmations that appeared for THIS listing.
      // Pointless on a dead session — every mobileconf call would fail too.
      BatchResult? confirmRes;
      if (!authExpired && mobileListingIds.isNotEmpty && before != null) {
        try {
          final latest = await confirmations.fetch(widget.account);
          if (!mounted) return;
          final newConfs = newMarketConfirmations(
            before,
            latest,
            mobileListingIds,
          );
          if (newConfs.isNotEmpty) {
            confirmRes = await confirmations.respondMultiple(
              widget.account,
              newConfs,
              true,
            );
          }
        } catch (_) {
          // The listing itself already succeeded; fall through to the
          // "confirm it to finish" snackbar instead of an error state.
        }
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
      // Truthful reporting: a partial batch or a mid-batch session expiry
      // must never read as a full success.
      final String msg;
      if (authExpired) {
        msg = l.marketListedSessionExpired(listed, ids.length);
      } else if (listed < ids.length) {
        msg = l.marketListedPartial(listed, ids.length);
      } else if (pending > 0 &&
          (confirmRes == null || !autoConfirmSucceeded(confirmRes, pending))) {
        msg = (confirmRes != null && confirmRes.ok > 0)
            ? l.marketConfirmPartial(confirmRes.ok, pending)
            : l.marketListed;
      } else {
        msg = l.marketListedDone;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } on CommunityAuthException {
      // The session cookie was already stale before anything listed — point
      // the user at re-auth instead of echoing a raw exception.
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.sessionExpired;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.marketListFailed(describeError(l, e));
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).extension<AvaTokens>()!;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        decoration: BoxDecoration(
          color: t.panel2,
          borderRadius: BorderRadius.vertical(top: Radius.circular(t.radius)),
          border: Border.all(color: t.line, width: t.borderWidth),
        ),
        padding: context.rInsets(all: 20),
        child: ListView(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          children: [
            Row(
              children: [
                if (widget.item.iconUrl.isNotEmpty)
                  Image.network(
                    widget.item.iconUrl,
                    width: context.r(48),
                    cacheWidth: context.rCache(48),
                  ),
                SizedBox(width: context.r(12)),
                Expanded(
                  child: Text(
                    widget.item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: t.text,
                      fontSize: context.r(15),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(12)),
            if (_loadingPrice)
              const LinearProgressIndicator()
            else ...[
              Wrap(
                children: [
                  if (_price?.lowest != null)
                    Text(
                      '${l.marketLowest}: ${_price!.lowest}  ',
                      style: TextStyle(color: t.good, fontSize: context.r(13)),
                    ),
                  if (_price?.median != null)
                    Text(
                      '${l.marketMedian}: ${_price!.median}',
                      style: TextStyle(color: t.muted, fontSize: context.r(13)),
                    ),
                  if (_price?.lowest == null && _price?.median == null)
                    Text(
                      l.marketPriceUnavailable,
                      style: TextStyle(color: t.muted, fontSize: context.r(12)),
                    ),
                ],
              ),
              if (_history.length >= 2) ...[
                SizedBox(height: context.r(8)),
                SizedBox(
                  height: context.r(48),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: MarketSparkline(_history, t.accent, t.line),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: _SparkLabel(
                          text:
                              '${l.marketHigh} ${_history.reduce((a, b) => a > b ? a : b).toStringAsFixed(2)}',
                          color: t.good,
                          panel: t.panel2,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: _SparkLabel(
                          text:
                              '${l.marketLow} ${_history.reduce((a, b) => a < b ? a : b).toStringAsFixed(2)}',
                          color: t.bad,
                          panel: t.panel2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
            SizedBox(height: context.r(14)),
            Row(
              children: [
                Expanded(
                  child: _priceField(
                    _receive,
                    l.marketYouReceive,
                    (value) => _priceChanged(value, buyer: false),
                    t,
                  ),
                ),
                SizedBox(width: context.r(12)),
                Expanded(
                  child: _priceField(
                    _buyer,
                    l.marketBuyerPays,
                    (value) => _priceChanged(value, buyer: true),
                    t,
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(4)),
            if (_loadingFees)
              const LinearProgressIndicator()
            else if (_fees == null)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _feesAuthExpired
                          ? l.sessionExpired
                          : l.marketFeesUnavailable,
                      style: TextStyle(color: t.bad, fontSize: context.r(12)),
                    ),
                  ),
                  if (widget.wallet.hasMarketRounding)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _loadingFees = true;
                          _feesAuthExpired = false;
                        });
                        _loadFees();
                      },
                      child: Text(l.commonRetry),
                    ),
                ],
              )
            else
              Text(
                _quote == null
                    ? l.marketFeeNote
                    : '${l.marketSteamFee} ${_fromMinor(_quote!.steamFee)} · '
                          '${l.marketPublisherFee} ${_fromMinor(_quote!.publisherFee)}',
                style: TextStyle(color: t.muted, fontSize: context.r(11)),
              ),
            if (widget.assetIds.length > 1)
              Padding(
                padding: context.rInsets(v: 8),
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${l.marketQuantity}  ',
                      style: TextStyle(color: t.text, fontSize: context.r(14)),
                    ),
                    IconButton(
                      onPressed: !_busy && _quantity > 1
                          ? () => setState(() => _quantity--)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text(
                      '$_quantity',
                      style: TextStyle(
                        color: t.accent,
                        fontSize: context.r(18),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: !_busy && _quantity < widget.assetIds.length
                          ? () => setState(() => _quantity++)
                          : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                    Text(
                      '/ ${widget.assetIds.length}',
                      style: TextStyle(color: t.muted, fontSize: context.r(13)),
                    ),
                    TextButton(
                      onPressed: !_busy && _quantity < widget.assetIds.length
                          ? () => setState(
                              () => _quantity = widget.assetIds.length,
                            )
                          : null,
                      child: Text(l.marketMax),
                    ),
                  ],
                ),
              ),
            Material(
              type: MaterialType.transparency,
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: _autoConfirm,
                onChanged: _busy
                    ? null
                    : (v) => setState(() => _autoConfirm = v),
                subtitle: _autoConfirm ? Text(l.marketAutoConfirmInfo) : null,
                title: Text(
                  l.marketAutoConfirm,
                  style: TextStyle(fontSize: context.r(13)),
                ),
              ),
            ),
            if (_error != null) Text(_error!, style: TextStyle(color: t.bad)),
            SizedBox(height: context.r(12)),
            FilledButton(
              onPressed: _busy || _quote == null ? null : _list,
              child: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l.marketListButton),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceField(
    TextEditingController c,
    String label,
    ValueChanged<String> onChanged,
    AvaTokens t,
  ) {
    return TextField(
      controller: c,
      enabled: !_busy && _fees != null,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      // Validate the entire paste. Stripping a sign or other unexpected
      // characters could turn malformed input into a different valid price.
      onChanged: onChanged,
      style: TextStyle(fontSize: context.r(20), fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        labelText: label,
        suffixText: _fees == null
            ? null
            : steamCurrencyCode(widget.wallet.currency),
        isDense: true,
        contentPadding: context.rInsets(h: 12, v: 10),
        border: const OutlineInputBorder(),
      ),
    );
  }
}

/// High/low tag over the sparkline — a translucent panel backing keeps it
/// readable when it lands on top of the line.
class _SparkLabel extends StatelessWidget {
  final String text;
  final Color color;
  final Color panel;
  const _SparkLabel({
    required this.text,
    required this.color,
    required this.panel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.r(4),
        vertical: context.r(1),
      ),
      decoration: BoxDecoration(
        color: panel.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: context.r(10.5)),
      ),
    );
  }
}

/// Market price history shared by the sell sheet and item details.
class MarketSparkline extends CustomPainter {
  final List<double> data;
  final Color line;
  final Color grid;
  MarketSparkline(this.data, this.line, this.grid);

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;
    var lo = data.first, hi = data.first;
    for (final v in data) {
      if (v < lo) lo = v;
      if (v > hi) hi = v;
    }
    final range = (hi - lo).abs() < 1e-9 ? 1.0 : hi - lo;
    final dx = size.width / (data.length - 1);
    final path = Path();
    for (var i = 0; i < data.length; i++) {
      final x = dx * i;
      final y = size.height - ((data[i] - lo) / range) * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    // baseline
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      Paint()
        ..color = grid
        ..strokeWidth = 1,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(MarketSparkline old) => old.data != data;
}
