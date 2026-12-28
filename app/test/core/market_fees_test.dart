import 'package:ava/src/core/market_fees.dart';
import 'package:ava/src/core/models/steam_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Constants read live from g_rgWalletInfo for a CNY wallet:
  // steam 5%, publisher 10%, market_minimum 7, increment 1.
  const cny = WalletInfo(
    currency: 23,
    steamFeePct: 0.05,
    publisherFeePct: 0.10,
    marketMinimum: 7,
    currencyIncrement: 1,
  );
  const fees = MarketFees(cny);

  group('buyerPays matches Steam ground truth (CNY 5%/10%, min 7)', () {
    // {youReceive: buyerPays} captured live from Steam's GetTotalWithFees.
    const samples = {
      1: 21,
      7: 21,
      10: 24,
      50: 64,
      100: 117,
      233: 267,
      999: 1147,
      1000: 1150,
      12345: 14196,
    };
    samples.forEach((receive, expected) {
      test('receive $receive -> buyer pays $expected', () {
        expect(fees.buyerPays(receive), expected);
      });
    });
  });

  test('breakdown splits steam + publisher fees correctly', () {
    final b = fees.breakdown(100);
    expect(b.steamFee, 7); // max(floor(100*0.05)=5, 7) = 7
    expect(b.publisherFee, 10); // floor(100*0.10) = 10
    expect(b.buyerPays, 117);
    expect(b.totalFee, 17);
  });

  test('receiveFromTotal is the inverse of buyerPays', () {
    for (final receive in [7, 10, 50, 100, 233, 999, 1000, 12345]) {
      final total = fees.buyerPays(receive);
      expect(
        fees.receiveFromTotal(total),
        receive,
        reason: 'total $total should map back to receive $receive',
      );
    }
  });

  test('USD-like wallet (min 1) uses the standard minimums', () {
    const usd = MarketFees(WalletInfo.fallback);
    // receive 100c: steam max(5,1)=5, publisher max(10,1)=10 -> buyer 115
    expect(usd.buyerPays(100), 115);
  });

  const steam = {
    'ecurrency': 23,
    'fee_rate': '0.0500000000000000028',
    'fee_cap': '12',
    'fee_cap_usd': '2',
  };
  const publisher = {'ecurrency': '23', 'fee_rate': 0.10, 'fee_cap': 40};
  const live = {'success': 1, 'steam_fee': steam, 'publisher_fee': publisher};

  test(
    'separate local currency caps support exact inverse at each boundary',
    () {
      final current = MarketFees.fromJson(cny, live);
      for (final (amount, platform, game) in [
        (239, 11, 23),
        (240, 12, 24),
        (399, 12, 39),
        (400, 12, 40),
        (81000, 12, 40),
      ]) {
        final quote = current.breakdown(amount);
        expect(quote.steamFee, platform);
        expect(quote.publisherFee, game);
        expect(
          current.quoteFromTotal(amount + platform + game)?.receive,
          amount,
        );
      }
    },
  );

  test('zero caps are uncapped and near-zero rates have no minimum fee', () {
    final current = MarketFees.fromJson(cny, {
      ...live,
      'steam_fee': {...steam, 'fee_cap': '0', 'fee_rate': '0.08'},
      'publisher_fee': {...publisher, 'fee_rate': '0.00001'},
    });
    expect(current.buyerPays(10000), 10800);
    expect(current.buyerPays(10000, publisherPct: 0.1), 10800);
    expect(current.quoteFromTotal(10800)?.receive, 10000);
    expect(current.buyerPays(0), 0);
  });

  test(
    'unavailable, malformed and other-currency rates never become estimates',
    () {
      for (final response in [
        {...live, 'success': false},
        {...live, 'steam_fee': null},
        {
          ...live,
          'publisher_fee': {...publisher, 'ecurrency': 1},
        },
        {
          ...live,
          'steam_fee': {...steam, 'fee_rate': 'NaN'},
        },
        {
          ...live,
          'steam_fee': {...steam, 'fee_rate': '5%'},
        },
        {
          ...live,
          'publisher_fee': {...publisher, 'fee_cap': -1},
        },
        {
          ...live,
          'steam_fee': {...steam, 'fee_cap': '12.1'},
        },
      ]) {
        expect(() => MarketFees.fromJson(cny, response), throwsFormatException);
      }
      expect(
        () => MarketFees.fromJson(WalletInfo.fallback, live),
        throwsFormatException,
      );
    },
  );

  test(
    'seller amounts round up and fees round to nearest step before caps',
    () {
      const stepped = MarketFees(
        WalletInfo(
          currency: 8,
          marketMinimum: 100,
          currencyIncrement: 100,
          steamFeePct: 0.05,
          publisherFeePct: 0.1,
          tradeMaxBalance: 3500,
        ),
        publisherFeeCap: 250,
      );
      final rounded = stepped.breakdown(2901);
      expect(rounded.receive, 3000);
      expect(rounded.steamFee, 200);
      expect(rounded.publisherFee, 250);
      expect(stepped.quoteFromTotal(3450)?.receive, 3000);
      expect(stepped.quoteFromReceive(2901), isNull);
      expect(stepped.quoteFromReceive(3100), isNull);
      expect(stepped.quoteFromTotal(3550), isNull);
    },
  );

  test(
    'prices below the minimum or between attainable totals are rejected',
    () {
      expect(fees.quoteFromReceive(6), isNull);
      expect(fees.quoteFromTotal(20), isNull);
      expect(fees.quoteFromTotal(21)?.receive, 7);
      expect(fees.buyerPays(99), 115);
      expect(fees.buyerPays(100), 117);
      expect(fees.receiveFromTotal(116), 99);
      expect(fees.quoteFromTotal(116), isNull);
    },
  );
}
