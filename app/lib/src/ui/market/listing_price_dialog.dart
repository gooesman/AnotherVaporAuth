import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/providers.dart';
import '../../core/market_fees.dart';
import '../../core/models/market_search.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/models/steam_item.dart';
import '../../core/protocol/market_activity.dart';
import '../../core/steam_currency.dart';
import '../../services/steam_request_scope.dart';
import 'sell_sheet.dart';

class ListingPriceDialog extends ConsumerStatefulWidget {
  const ListingPriceDialog({
    super.key,
    required this.account,
    required this.listing,
  });
  final SteamGuardAccount account;
  final MarketListing listing;
  @override
  ConsumerState<ListingPriceDialog> createState() => _PriceState();
}

class _PriceState extends ConsumerState<ListingPriceDialog> {
  final _scope = SteamRequestScope();
  late final int _currency = widget.listing.originalCurrency!;
  late final int _current = widget.listing.originalUnitPrice!;
  late final _receive = TextEditingController(text: _amount(_current));
  final _total = TextEditingController();
  int? _amountToSubmit;
  MarketFees? _fees;
  MarketBook? _book;
  bool _loading = true;
  bool _fromBuyer = false;
  FeeBreakdown? _quote;

  static String _amount(int minor) => (minor / 100).toStringAsFixed(2);

  @override
  void initState() {
    super.initState();
    _loadFees();
    _compare();
  }

  @override
  void dispose() {
    _scope.cancel();
    _receive.dispose();
    _total.dispose();
    super.dispose();
  }

  Future<void> _loadFees() async {
    final inventory = ref.read(inventoryClientProvider);
    final client = ref.read(marketClientProvider);
    final account = widget.account;
    try {
      _fees = await _scope.run(() async {
        final wallet = await inventory.wallet(account);
        if (!mounted || wallet.currency != _currency) return null;
        return client.feeStructure(account, widget.listing.appid, wallet);
      });
    } catch (_) {
      // A seller can still update the exact original-currency net amount.
    }
    if (mounted) {
      _loading = false;
      _change(false);
    }
  }

  Future<void> _compare() async {
    final listing = widget.listing;
    if (listing.marketHashName.isEmpty) return;
    final client = ref.read(marketClientProvider);
    try {
      final book = await _scope.run(
        () => client.orderBook(
          MarketSearchItem(
            appid: listing.appid,
            marketHashName: listing.marketHashName,
            name: listing.name,
          ),
          widget.account,
        ),
      );
      if (mounted && book.ask > 0 && book.currency == _currency) {
        setState(() => _book = book);
      }
    } catch (_) {
      // Never use an unavailable minimum to set a price.
    }
  }

  void _change(bool fromBuyer) {
    final raw = parsePriceToMinor(fromBuyer ? _total.text : _receive.text);
    setState(() {
      _fromBuyer = fromBuyer;
      _quote = raw == null
          ? null
          : fromBuyer
          ? _fees?.quoteFromTotal(raw)
          : _fees?.quoteFromReceive(raw);
      _amountToSubmit = _fees == null && !fromBuyer ? raw : _quote?.receive;
      final value = fromBuyer ? _quote?.receive : _quote?.buyerPays;
      (fromBuyer ? _receive : _total).text = value == null
          ? ''
          : _amount(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final quote = _quote, amount = _amountToSubmit, book = _book;
    Widget field(bool buyer) => TextFormField(
      autofocus: !buyer,
      controller: buyer ? _total : _receive,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: buyer ? l.marketBuyerPays : l.marketReceivePerUnit,
        suffixText: steamCurrencyCode(_currency),
        errorText: !_loading && buyer == _fromBuyer && amount == null
            ? l.marketInexactPrice
            : null,
      ),
      onChanged: (_) => _change(buyer),
    );
    return AlertDialog(
      scrollable: true,
      title: Text(l.marketReprice),
      content: SizedBox(
        width: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.listing.name),
            const SizedBox(height: 12),
            field(false),
            const SizedBox(height: 12),
            if (_loading)
              const LinearProgressIndicator()
            else if (_fees != null)
              field(true)
            else
              Text(l.marketFeesUnavailable),
            if (quote != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  '${l.marketSteamFee} ${_amount(quote.steamFee)} · ${l.marketPublisherFee} ${_amount(quote.publisherFee)}',
                ),
              ),
            if (book != null) ...[
              Text(
                '${l.marketLowest} ${formatSteamMoney(book.ask, _currency)}',
              ),
              if (quote != null)
                Text(
                  '${l.marketDifference} ${formatSteamMoney(quote.buyerPays - book.ask, _currency)}',
                ),
            ],
            if (amount != null && amount < _current)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(l.marketRepriceDecrease),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          onPressed: _loading || amount == null || amount == _current
              ? null
              : () => Navigator.pop(context, amount),
          child: Text(l.marketReprice),
        ),
      ],
    );
  }
}
