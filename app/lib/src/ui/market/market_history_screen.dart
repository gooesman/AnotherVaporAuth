import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/providers.dart';
import '../../app/responsive.dart';
import '../../app/theme.dart';
import '../../core/models/market_history.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/protocol/market_activity.dart';
import '../../core/steam_currency.dart';
import '../../services/auto_login.dart';
import '../../services/steam_api_client.dart';
import '../../services/steam_request_scope.dart';
import '../pending/session_retry.dart';
import '../widgets/ava_panel.dart';

class MarketHistoryScreen extends ConsumerStatefulWidget {
  const MarketHistoryScreen({super.key, required this.account});
  final SteamGuardAccount account;

  @override
  ConsumerState<MarketHistoryScreen> createState() => _MarketHistoryState();
}

class _MarketHistoryState extends ConsumerState<MarketHistoryScreen>
    with SessionRetryState {
  // Retain offsets, never previous pages of private transactions.
  final _starts = [0];
  MarketHistoryPage? _page;
  SteamRequestScope? _request;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(MarketHistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.account, oldWidget.account)) {
      _cancel();
      _starts.length = 1;
      _load();
    }
  }

  void _cancel() {
    _request?.cancel();
    _request = null;
  }

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  Future<void> _load() async {
    if (_request != null) return;
    final account = widget.account;
    final client = ref.read(marketClientProvider);
    final scope = SteamRequestScope();
    final start = _starts.last;
    setState(() {
      _request = scope;
      _error = null;
      _page = null;
    });
    try {
      // The listings page normally already has a valid session. Only renew
      // missing or rejected credentials, never on ordinary pagination.
      if (!account.session.hasAccessToken) {
        final controller = ref.read(appControllerProvider.notifier);
        final result = await ref.read(autoLoginProvider).ensureSession(account);
        if (result == AutoLoginOutcome.ok) {
          await controller.persistSession(account);
        }
        if (_request != scope) return;
        if (result == AutoLoginOutcome.failed) {
          throw const FormatException('Session unavailable');
        }
        if (result != AutoLoginOutcome.ok) {
          throw CommunityAuthException(401, '/market/history');
        }
      }
      final page = await fetchWithAutoRefresh(
        account,
        () => scope.run(() => client.marketHistory(account, start)),
        retryOnAnyError: false,
      );
      if (_request == scope) _page = page;
    } catch (error) {
      if (_request == scope) _error = error;
    } finally {
      if (_request == scope && mounted) setState(() => _request = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final tokens = Theme.of(context).extension<AvaTokens>()!;
    final page = _page;
    final busy = _request != null;
    final account = widget.account.accountName;
    final start = _starts.last;
    final count = page?.entries.length ?? 0;
    final material = MaterialLocalizations.of(context);
    return PopScope<void>(
      onPopInvokedWithResult: (popped, _) {
        if (popped) _cancel();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            [
              l.marketTransactions,
              if (account != null && account.isNotEmpty) account,
            ].join(' · '),
          ),
          actions: [
            IconButton(
              tooltip: l.commonRefresh,
              onPressed: busy ? null : _load,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                children: [
                  Expanded(child: _body(l, tokens)),
                  if (start > 0 || (page?.hasMore ?? false))
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          key: const ValueKey('market-history-previous'),
                          tooltip: material.previousPageTooltip,
                          onPressed: busy || start == 0
                              ? null
                              : () {
                                  _starts.removeLast();
                                  _load();
                                },
                          icon: const Icon(Icons.chevron_left),
                        ),
                        if (count > 0)
                          Flexible(
                            child: Text(
                              '${start + 1}–${start + count}${page?.total == null ? '' : ' / ${page!.total}'}',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        IconButton(
                          key: const ValueKey('market-history-next'),
                          tooltip: material.nextPageTooltip,
                          onPressed: !busy && page?.hasMore == true
                              ? () {
                                  _starts.add(start + count);
                                  _load();
                                }
                              : null,
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(AppLocalizations l, AvaTokens t) {
    final error = _error;
    if (_request != null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (error != null) {
      final auth = isAuthError(error);
      final limited =
          error is SteamApiException &&
          (error.eresult == 84 || error.httpStatus == 429);
      return scrollableCentered(
        sessionErrorBody(
          l,
          t,
          error: auth
              ? l.sessionExpired
              : limited
              ? l.marketSearchRateLimited
              : l.marketHistoryFailed,
          needsLogin: auth,
          onSignIn: () => signInThen(widget.account, _load),
          onRetry: _load,
        ),
      );
    }
    final rows = _page?.entries ?? const <MarketHistoryEntry>[];
    if (rows.isEmpty) return Center(child: Text(l.marketHistoryEmpty));
    return ListView.separated(
      key: ValueKey(_starts.last),
      padding: context.rSafeInsets(all: 12),
      itemCount: rows.length,
      separatorBuilder: (_, _) => SizedBox(height: context.r(8)),
      itemBuilder: (_, i) => _HistoryRow(rows[i]),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow(this.entry);
  final MarketHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AvaTokens>()!;
    final l = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    final time = entry.time;
    final (label, color, sign) = switch (entry.kind) {
      MarketHistoryKind.sold => (l.marketHistorySold, t.good, '+'),
      MarketHistoryKind.bought => (l.marketHistoryBought, t.accent, '−'),
      MarketHistoryKind.listed => (l.marketHistoryListed, t.muted, ''),
      MarketHistoryKind.removed => (l.marketHistoryRemoved, t.muted, ''),
      MarketHistoryKind.other => (l.marketHistoryOther, t.muted, ''),
    };
    final item = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(entry.name, style: Theme.of(context).textTheme.titleSmall),
        SizedBox(height: context.r(6)),
        Wrap(
          spacing: context.r(10),
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AvaChip(label: label, color: color),
            if (time != null)
              Text(
                '${material.formatShortDate(time)}  ${material.formatTimeOfDay(TimeOfDay.fromDateTime(time), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}',
                style: TextStyle(color: t.muted, fontSize: context.r(12)),
              ),
          ],
        ),
      ],
    );
    final value = Text(
      entry.amount != null && entry.currency != null
          ? '$sign${formatSteamMoney(entry.amount!, entry.currency!)}'
          : '—',
      style: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
    return AvaPanel(
      padding: context.rInsets(all: 14),
      child: LayoutBuilder(
        builder: (context, c) {
          if (sign.isEmpty) return item;
          if (c.maxWidth < MediaQuery.textScalerOf(context).scale(470)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                item,
                SizedBox(height: context.r(8)),
                value,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: item),
              SizedBox(width: context.r(16)),
              value,
            ],
          );
        },
      ),
    );
  }
}
