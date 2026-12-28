import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/providers.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/protocol/market_activity.dart';
import '../../core/steam_currency.dart';
import '../../services/steam_request_scope.dart';
import 'item_market_actions.dart';
import 'market_history_screen.dart';

class MarketOrdersMenu extends ConsumerWidget {
  const MarketOrdersMenu({super.key, required this.account});
  final SteamGuardAccount account;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return PopupMenuButton<String>(
      itemBuilder: (_) => [
        PopupMenuItem(value: 'buyorders', child: Text(l.marketBuyOrders)),
        PopupMenuItem(value: 'history', child: Text(l.marketTransactions)),
      ],
      onSelected: (route) {
        if (route == 'history') {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => MarketHistoryScreen(account: account),
            ),
          );
        } else {
          showDialog<void>(
            context: context,
            builder: (_) => _Orders(account: account),
          );
        }
      },
    );
  }
}

Future<void> _openBuyOrders(BuildContext context, WidgetRef ref) async {
  var opened = false;
  try {
    opened = await ref.read(itemMarketLauncherProvider)(
      Uri.https('steamcommunity.com', '/market/buyorders'),
    );
  } catch (_) {}
  if (context.mounted && !opened) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).itemMarketOpenFailed),
      ),
    );
  }
}

class _Orders extends ConsumerStatefulWidget {
  const _Orders({required this.account});
  final SteamGuardAccount account;
  @override
  ConsumerState<_Orders> createState() => _OrdersState();
}

class _OrdersState extends ConsumerState<_Orders> {
  SteamRequestScope? _scope;
  List<MarketOrder> _items = const [];
  int _start = 0, _total = 0;
  bool _failed = false;
  @override
  void initState() {
    super.initState();
    _load(0);
  }

  @override
  void dispose() {
    _scope?.cancel();
    super.dispose();
  }

  Future<void> _load(int start) async {
    final client = ref.read(marketClientProvider);
    final scope = SteamRequestScope();
    setState(() {
      _scope = scope;
      _failed = false;
      _start = start;
    });
    try {
      final page = await scope.run(
        () => client.buyOrders(widget.account, start),
      );
      _items = page.orders;
      _total = page.total;
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) setState(() => _scope = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l.marketBuyOrders),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_scope != null)
              const CircularProgressIndicator()
            else if (_failed) ...[
              Text(l.marketSearchUnavailable),
              TextButton(
                onPressed: () => _load(_start),
                child: Text(l.commonRetry),
              ),
            ] else if (_items.isEmpty)
              Text(l.marketNoOrders)
            else ...[
              for (final order in _items)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(order.name),
                  subtitle: Text(
                    '${formatSteamMoney(order.price, order.currency)} · ${order.quantity - order.remaining}/${order.quantity}',
                  ),
                ),
              if (_total > 20)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _start > 0 ? () => _load(_start - 20) : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Text('${_start + 1}–${_start + _items.length} / $_total'),
                    IconButton(
                      onPressed: _start + 20 < _total
                          ? () => _load(_start + 20)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => _openBuyOrders(context, ref),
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
