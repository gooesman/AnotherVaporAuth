import 'models/steam_item.dart';

/// Steam's market dialog calculates per-unit fees in wallet minor units.
/// The wallet supplies rounding rules. Rates and caps come from the game's
/// fee structure in that same currency, never from the USD equivalent cap.
class MarketFees {
  final WalletInfo wallet;
  final double? _steamRate;
  final double? _publisherRate;
  final int steamFeeCap;
  final int publisherFeeCap;

  const MarketFees(
    this.wallet, {
    this._steamRate,
    this._publisherRate,
    this.steamFeeCap = 0,
    this.publisherFeeCap = 0,
  });

  factory MarketFees.fromJson(WalletInfo wallet, Map<String, dynamic> json) {
    if (!wallet.hasMarketRounding ||
        !const [true, 1, '1'].contains(json['success'])) {
      throw const FormatException('Steam fee structure unavailable.');
    }

    ({double rate, int cap}) readFee(String key) {
      final data = json[key];
      if (data is Map && '${data['ecurrency']}' == '${wallet.currency}') {
        final rate = double.tryParse('${data['fee_rate']}');
        final cap = int.tryParse('${data['fee_cap']}', radix: 10);
        if (rate != null && rate >= 0 && rate <= 1 && cap != null && cap >= 0) {
          return (rate: rate, cap: cap);
        }
      }
      throw const FormatException('Invalid or mismatched Steam fee data.');
    }

    final steam = readFee('steam_fee');
    final publisher = readFee('publisher_fee');
    return MarketFees(
      wallet,
      steamRate: steam.rate,
      steamFeeCap: steam.cap,
      publisherRate: publisher.rate,
      publisherFeeCap: publisher.cap,
    );
  }

  /// Steam rounds the seller price UP to an increment, but rounds each
  /// truncated fee to the NEAREST increment before applying its own cap.
  int toValidMarketPrice(int price) {
    if (price <= wallet.marketMinimum) return wallet.marketMinimum;
    final step = wallet.currencyIncrement;
    return ((price + step - 1) ~/ step) * step;
  }

  int _fee(int base, double rate, int cap) {
    if (rate <= 1e-5) return 0;
    final raw = (base * rate).truncate();
    final step = wallet.currencyIncrement;
    final fee = raw <= wallet.marketMinimum
        ? wallet.marketMinimum
        : raw <= step
        ? step
        : (raw / step).round() * step;
    return cap > 0 && fee >= cap ? cap : fee;
  }

  int buyerPays(int receive, {double? publisherPct}) =>
      breakdown(receive, publisherPct: publisherPct).buyerPays;

  /// Find the largest valid seller amount within the buyer's budget.
  /// Monotonic search works across both caps, zero rates and price gaps.
  int receiveFromTotal(int total, {double? publisherPct}) {
    if (total <= 0) return 0;
    var low = wallet.marketMinimum;
    var high = total;
    while (low < high) {
      final mid = low + (high - low + 1) ~/ 2;
      if (buyerPays(mid, publisherPct: publisherPct) <= total) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    return toValidMarketPrice(low);
  }

  /// A seller amount can be submitted only if Steam won't silently round it.
  FeeBreakdown? quoteFromReceive(int receive, {double? publisherPct}) {
    final quote = breakdown(receive, publisherPct: publisherPct);
    if (receive <= 0 ||
        receive != quote.receive ||
        quote.buyerPays < 3 * wallet.marketMinimum ||
        quote.buyerPays > (wallet.tradeMaxBalance ?? 0x7fffffff)) {
      return null;
    }
    return quote;
  }

  /// Never submit an approximate inverse as if it matched the entered total.
  FeeBreakdown? quoteFromTotal(int total, {double? publisherPct}) {
    final receive = receiveFromTotal(total, publisherPct: publisherPct);
    final quote = quoteFromReceive(receive, publisherPct: publisherPct);
    return quote?.buyerPays == total ? quote : null;
  }

  FeeBreakdown breakdown(int receive, {double? publisherPct}) {
    final base = receive == 0 ? 0 : toValidMarketPrice(receive);
    final steam = base == 0
        ? 0
        : _fee(base, _steamRate ?? wallet.steamFeePct, steamFeeCap);
    final publisher = base == 0
        ? 0
        : _fee(
            base,
            _publisherRate ?? publisherPct ?? wallet.publisherFeePct,
            publisherFeeCap,
          );
    return FeeBreakdown(
      receive: base,
      steamFee: steam,
      publisherFee: publisher,
      buyerPays: base + steam + publisher,
    );
  }
}

class FeeBreakdown {
  final int receive;
  final int steamFee;
  final int publisherFee;
  final int buyerPays;
  const FeeBreakdown({
    required this.receive,
    required this.steamFee,
    required this.publisherFee,
    required this.buyerPays,
  });

  int get totalFee => steamFee + publisherFee;
}
