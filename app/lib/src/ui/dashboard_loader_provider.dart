import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/providers.dart';
import '../services/account_dashboard_loader.dart';
import 'friends/friends_screen.dart' show friendsClientProvider;

final accountDashboardLoaderProvider = Provider<AccountDashboardLoader>((ref) {
  final controller = ref.read(appControllerProvider.notifier);
  final loader = AccountDashboardLoader(
    inventory: ref.read(inventoryClientProvider),
    market: ref.read(marketClientProvider),
    friends: ref.read(friendsClientProvider),
    api: ref.read(apiClientProvider),
    persistSession: (account) async {
      await controller.persistSession(account);
    },
  );
  ref.listen(appControllerProvider, (previous, next) {
    final data = next.value;
    if (data == null || data.locked) {
      loader.clear();
    } else if (previous?.value != null) {
      loader.retainAccounts(data.visibleAccounts);
    }
  });
  ref.onDispose(loader.clear);
  return loader;
});
