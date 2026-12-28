import '../json_coerce.dart';

enum MarketHistoryKind { listed, removed, sold, bought, other }

class MarketHistoryEntry {
  const MarketHistoryEntry({
    required this.kind,
    required this.name,
    required this.time,
    required this.amount,
    required this.currency,
  });

  final MarketHistoryKind kind;
  final String name;
  final DateTime? time;
  final int? amount;
  final int? currency;

  factory MarketHistoryEntry.fromJson(Map<String, dynamic> row) {
    final kind = switch (asInt(row['event_type'])) {
      1 => MarketHistoryKind.listed,
      2 => MarketHistoryKind.removed,
      3 => MarketHistoryKind.sold,
      4 => MarketHistoryKind.bought,
      _ => MarketHistoryKind.other,
    };
    final description = row['description'];
    final name = description is Map
        ? [
            description['market_name'],
            description['name'],
            description['market_hash_name'],
          ].whereType<String>().where((s) => s.trim().isNotEmpty).firstOrNull
        : null;
    final stamp = asInt(row['time_event']);
    final millis = stamp < 10000000000 ? stamp * 1000 : stamp;
    final purchase = row['purchase'];
    int? amount, currency;
    // Never substitute the search currency or today's fee schedule for a
    // historical transaction. Steam supplies the two wallet sides separately.
    if (purchase is Map) {
      if (kind == MarketHistoryKind.sold) {
        amount = _minor(purchase['received_amount']);
        currency = _minor(purchase['received_currencyid']);
      } else if (kind == MarketHistoryKind.bought) {
        final paid = _minor(purchase['paid_amount']);
        final fee = _minor(purchase['paid_fee']);
        final tax = _minor(purchase['added_tax'] ?? 0);
        if (paid != null && fee != null && tax != null) {
          amount = paid + fee + tax;
        }
        currency = _minor(purchase['currencyid']);
      }
    }
    if (currency != null && currency >= 2000) currency -= 2000;
    return MarketHistoryEntry(
      kind: kind,
      name: name ?? '—',
      time: millis > 0 && millis < 10000000000000
          ? DateTime.fromMillisecondsSinceEpoch(millis)
          : null,
      amount: amount,
      currency: currency != null && currency > 0 ? currency : null,
    );
  }

  static int? _minor(Object? value) {
    final number = int.tryParse('$value');
    return number != null && number >= 0 && number <= 0x7fffffff
        ? number
        : null;
  }
}

class MarketHistoryPage {
  const MarketHistoryPage(this.entries, this.total, this.hasMore);
  final List<MarketHistoryEntry> entries;
  final int? total;
  final bool hasMore;

  factory MarketHistoryPage.fromJson(Map<String, dynamic> data, int start) {
    final rows = data['rgItems'] ?? data['rgEvents'];
    final total = asIntOrNull(data['cTotal']);
    if (asInt(data['eResult']) != 1 ||
        rows is! List ||
        (total != null && total < 0)) {
      throw const FormatException('Invalid market history page');
    }
    final entries = <MarketHistoryEntry>[];
    for (final row in rows) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException('Invalid market history entry');
      }
      entries.add(MarketHistoryEntry.fromJson(row));
    }
    final more = total != null
        ? start + rows.length < total
        : data['bMore'] == true || asInt(data['bMore']) == 1;
    return MarketHistoryPage(entries, total, rows.isNotEmpty && more);
  }
}
