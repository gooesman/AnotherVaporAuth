import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/market_favorites.dart';
import '../../app/providers.dart';
import '../../core/models/steam_guard_account.dart';
import '../../core/protocol/market_activity.dart';
import '../../services/auto_login.dart';
import '../../services/steam_request_scope.dart';

class MarketWatchlistImport extends ConsumerStatefulWidget {
  const MarketWatchlistImport({super.key, required this.account});
  final SteamGuardAccount account;

  @override
  ConsumerState<MarketWatchlistImport> createState() => _WatchImportState();
}

class _WatchImportState extends ConsumerState<MarketWatchlistImport> {
  SteamRequestScope? _request;

  @override
  void dispose() {
    _request?.cancel();
    super.dispose();
  }

  Future<void> _import() async {
    final l = AppLocalizations.of(context);
    final account = widget.account;
    final scope = SteamRequestScope();
    setState(() => _request = scope);
    var message = l.marketSearchUnavailable;
    try {
      final outcome = await ref.read(autoLoginProvider).ensureSession(account);
      if (!mounted || widget.account != account) return;
      if (outcome != AutoLoginOutcome.ok) {
        message = l.sessionExpired;
      } else {
        final client = ref.read(marketClientProvider);
        final items = await scope.run(() => client.steamWatchlist(account));
        if (!mounted || widget.account != account) return;
        if (items.isEmpty) {
          message = l.marketWatchImportEmpty;
        } else {
          await ref.read(marketFavoritesProvider.notifier).importItems(items);
          message = '${l.marketWatchImport} · ${items.length}';
        }
      }
    } catch (_) {
      message = l.marketFavoriteSaveFailed;
    } finally {
      if (mounted) setState(() => _request = null);
    }
    if (mounted && widget.account == account) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) => TextButton.icon(
    icon: _request == null
        ? const Icon(Icons.cloud_download_outlined, size: 18)
        : const SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
    label: Text(AppLocalizations.of(context).marketWatchImport),
    onPressed: _request == null ? _import : null,
  );
}
