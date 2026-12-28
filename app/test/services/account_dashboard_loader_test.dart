import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:ava/src/core/models/session_data.dart';
import 'package:ava/src/core/models/steam_friend.dart';
import 'package:ava/src/core/models/steam_guard_account.dart';
import 'package:ava/src/core/proto/protobuf_wire.dart';
import 'package:ava/src/core/protocol/inventory_client.dart';
import 'package:ava/src/core/protocol/market_client.dart';
import 'package:ava/src/services/account_dashboard_loader.dart';
import 'package:ava/src/services/steam_api_client.dart';
import 'package:ava/src/services/steam_request_scope.dart';
import 'package:dio/dio.dart';
// Already pinned through flutter_test; no new runtime or test dependency.
// ignore: depend_on_referenced_packages
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

class _Adapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  final cancelled = <String>[];
  FutureOr<ResponseBody> Function(RequestOptions) respond = _success;
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    cancelFuture?.then((_) => cancelled.add(options.uri.path));
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Map<String, Object?> body, [int status = 200]) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        'content-type': ['application/json'],
      },
    );
const _listingPath = '/market/activelistings';
const _emptyPage = {'eResult': 1, 'rgItems': [], 'cTotal': 0};

ResponseBody _listingPage(
  RequestOptions request, {
  List<String> categories = const ['active', 'onhold', 'pendingconfirmation'],
}) {
  final steamId = RegExp(
    r'steamLoginSecure=(\d+)',
  ).firstMatch(request.headers['Cookie'] as String)!.group(1)!;
  final queries = [
    for (final category in categories)
      {
        'queryKey': [
          'listings',
          {'category': category, 'bGetAllData': true},
          0,
          50,
        ],
        'state': {'status': 'success', 'data': _emptyPage},
      },
  ];
  final page = jsonEncode({
    'UserConfig': {'logged_in': true, 'steamid': steamId},
    'renderContext': {
      'queryData': jsonEncode({'queries': queries}),
    },
  });
  return ResponseBody.fromString(
    '<script id="valve-ssr-data" type="application/json">$page</script>',
    200,
  );
}

ResponseBody _success(RequestOptions request) {
  if (request.uri.path == _listingPath) return _listingPage(request);
  if (request.uri.path.endsWith('/inventory/')) {
    return ResponseBody.fromString(
      'var g_rgWalletInfo = {"wallet_currency":23,"wallet_balance":12345};',
      200,
    );
  }
  return _json({'data': _emptyPage});
}

ResponseBody _summaries(RequestOptions request) {
  if (request.uri.path.endsWith('/friends/')) {
    return ResponseBody.fromString('''
      <div class="profile_friends">
        <div class="friend_block_v2 online" data-steamid="76561198000000002">
          <div class="friend_block_content">Synthetic friend<br></div>
        </div>
      </div>
    ''', 200);
  }
  if (request.uri.path.endsWith('/inventory/')) {
    return ResponseBody.fromString('''
      var g_rgAppContextData = {"730":{"name":"Counter-Strike 2","rgContexts":{
        "2":{"name":"Inventory","asset_count":12},
        "16":{"name":"Trade-protected Items","asset_count":3}
      }}};
    ''', 200);
  }
  return _success(request);
}

SteamGuardAccount _account([int id = 1]) => SteamGuardAccount(
  accountName: 'demo_$id',
  session: SessionData(
    steamId: 76561198000000000 + id,
    accessToken: 'synthetic',
    refreshToken: 'synthetic-refresh',
  ),
);

(_Adapter, AccountDashboardLoader, SteamApiClient) _loader(
  FakeAsync clock, {
  int maxEntries = 16,
  Duration listingInterval = Duration.zero,
  Future<void> Function(SteamGuardAccount)? persist,
}) {
  final adapter = _Adapter();
  final dio = Dio(
    BaseOptions(
      followRedirects: false,
      validateStatus: (status) => status != null && status < 500,
    ),
  )..httpClientAdapter = adapter;
  final api = SteamApiClient(dio: dio);
  return (
    adapter,
    AccountDashboardLoader(
      inventory: InventoryClient(api),
      market: MarketClient(api, listingInterval: listingInterval),
      api: api,
      persistSession: persist ?? (_) async {},
      now: () => DateTime(2026).add(clock.elapsed),
      maxEntries: maxEntries,
    ),
    api,
  );
}

void _flush(FakeAsync clock) {
  clock.flushMicrotasks();
  clock.elapse(Duration.zero);
  clock.flushMicrotasks();
}

void main() {
  test('closing during the gap cancels the next listing request', () {
    fakeAsync((clock) {
      const gap = Duration(milliseconds: 750);
      final (adapter, loader, _) = _loader(clock, listingInterval: gap);
      adapter.respond = (request) => request.uri.path == _listingPath
          ? _listingPage(request, categories: ['active'])
          : _success(request);
      final lease = loader.acquire(_account(), wallet: false, listings: true);
      _flush(clock);
      expect(adapter.requests.single.uri.path, _listingPath);
      expect(adapter.requests.single.uri.queryParameters['l'], 'english');
      clock.elapse(gap);
      expect(adapter.requests, hasLength(2));
      final next = adapter.requests.last;
      expect(next.uri.path, '/market/actions');
      expect(next.queryParameters['q'], 'QueryMyListings');
      expect(jsonDecode(next.queryParameters['qp'])[2]['category'], 'onhold');
      lease.release();
      clock.elapse(gap);
      expect(adapter.requests, hasLength(2));
      loader.clear();
    });
  });

  test(
    'listing cooldown survives navigation and manual refresh, per account',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final account = _account();
        DashboardLease open() =>
            loader.acquire(account, wallet: false, listings: true);
        adapter.respond = (_) => ResponseBody.fromString(
          '{}',
          429,
          headers: {
            'retry-after': ['7'],
          },
        );
        final first = open();
        _flush(clock);
        expect(first.data.listingCooldown, const Duration(seconds: 7));
        first.release();
        final second = open();
        second.refresh();
        clock.elapse(const Duration(seconds: 6));
        second.refresh();
        _flush(clock);
        expect(adapter.requests, hasLength(1));
        adapter.respond = _success;
        final other = loader.acquire(
          _account(2),
          wallet: false,
          listings: true,
        );
        _flush(clock);
        expect(adapter.requests, hasLength(2));
        expect(other.data.listings.value, isEmpty);
        clock.elapse(const Duration(seconds: 1));
        expect(adapter.requests, hasLength(2), reason: 'no automatic retry');
        second.refresh();
        _flush(clock);
        expect(adapter.requests.map((r) => r.uri.path), [
          _listingPath,
          _listingPath,
          _listingPath,
        ]);
        expect(second.data.listings.failed, isFalse);
        other.release();
        second.release();
        loader.clear();
      });
    },
  );

  test('a market write drops only this account’s listing snapshot', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      final account = _account();
      final home = loader.acquire(account, wallet: true, listings: true);
      final other = loader.acquire(_account(2), wallet: false, listings: true);
      _flush(clock);
      expect(adapter.requests, hasLength(3));
      expect(home.data.listings.value, isEmpty);
      loader.invalidateListings(account);
      expect(home.data.wallet.value?.balance, 12345);
      expect(home.data.listings.value, isNull);
      expect(other.data.listings.value, isEmpty);
      home.data.load();
      _flush(clock);
      expect(adapter.requests, hasLength(4));
      expect(adapter.requests.last.uri.path, _listingPath);
      expect(home.data.listings.value, isEmpty);
      home.release();
      other.release();
      loader.clear();
    });
  });

  test('optional summaries stay idle until a reader enables each card', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      adapter.respond = _summaries;
      final account = _account(1);
      final disabled = loader.acquire(account, wallet: false, listings: false);
      _flush(clock);
      disabled.refresh();
      _flush(clock);
      expect(adapter.requests, isEmpty);
      final enabled = loader.acquire(
        account,
        wallet: false,
        listings: false,
        friends: true,
        inventory: true,
      );
      _flush(clock);
      expect(adapter.requests.map((r) => r.uri.path), [
        '/profiles/76561198000000001/friends/',
        '/profiles/76561198000000001/inventory/',
      ]);
      expect(enabled.data.friends.value?.single.name, 'Synthetic friend');
      expect(enabled.data.friends.value?.single.state, SteamFriendState.online);
      expect(enabled.data.inventory.value?.games.map((g) => g.itemCount), [
        12,
        3,
      ]);
      expect(enabled.data.inventory.value?.games.map((g) => g.contextId), [
        '2',
        '16',
      ]);
      expect(enabled.friends, isTrue);
      expect(enabled.inventory, isTrue);
      expect(enabled.data.friends.failed, isFalse);
      expect(enabled.data.inventory.failed, isFalse);
      disabled.release();
      enabled.release();
      loader.clear();
    });
  });

  test(
    'summary readers share fetches and cancel each disabled card separately',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final pending = Completer<ResponseBody>();
        adapter.respond = (_) => pending.future;
        final account = _account(1);
        final both = loader.acquire(
          account,
          wallet: false,
          listings: false,
          friends: true,
          inventory: true,
        );
        final inventoryOnly = loader.acquire(
          account,
          wallet: false,
          listings: false,
          inventory: true,
        );
        _flush(clock);
        expect(adapter.requests, hasLength(2));
        expect(identical(both.data, inventoryOnly.data), isTrue);
        both.release();
        _flush(clock);
        expect(adapter.cancelled, ['/profiles/76561198000000001/friends/']);
        expect(inventoryOnly.data.friends.loading, isFalse);
        expect(inventoryOnly.data.inventory.loading, isTrue);
        inventoryOnly.release();
        _flush(clock);
        expect(
          adapter.cancelled,
          contains('/profiles/76561198000000001/inventory/'),
        );
        pending.complete(_summaries(adapter.requests.last));
        _flush(clock);
        expect(inventoryOnly.data.inventory.value, isNull);
        loader.clear();
      });
    },
  );

  test(
    'a stalled friends card does not block inventory or trigger item requests',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        adapter.respond = (request) => request.uri.path.endsWith('/friends/')
            ? Completer<ResponseBody>().future
            : _summaries(request);
        final lease = loader.acquire(
          _account(1),
          wallet: false,
          listings: false,
          friends: true,
          inventory: true,
        );
        _flush(clock);
        expect(lease.data.friends.loading, isTrue);
        expect(lease.data.inventory.value?.games, hasLength(2));
        clock.elapse(const Duration(seconds: 12));
        _flush(clock);
        expect(lease.data.friends.failed, isTrue);
        expect(lease.data.friends.needsLogin, isFalse);
        expect(adapter.requests, hasLength(2));
        expect(
          adapter.requests.any((r) => r.uri.path.startsWith('/inventory/')),
          isFalse,
        );
        lease.release();
        loader.clear();
      });
    },
  );

  test('summary cache expires, refreshes and is cleared with the account', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      adapter.respond = _summaries;
      final account = _account(1);
      DashboardLease acquire() => loader.acquire(
        account,
        wallet: false,
        listings: false,
        friends: true,
        inventory: true,
      );
      var lease = acquire();
      _flush(clock);
      lease.release();
      lease = acquire();
      _flush(clock);
      expect(adapter.requests, hasLength(2));
      lease.refresh();
      lease.refresh();
      _flush(clock);
      expect(adapter.requests, hasLength(4));
      lease.release();
      clock.elapse(const Duration(seconds: 31));
      lease = acquire();
      _flush(clock);
      expect(adapter.requests, hasLength(6));
      loader.retainAccounts([]);
      expect(lease.data.friends.value, isNull);
      expect(lease.data.inventory.value, isNull);
      expect(lease.data.friends.checkedAt, isNull);
      expect(lease.data.inventory.checkedAt, isNull);
      lease.release();
      loader.clear();
    });
  });

  test(
    'moving the same account object to another source discards its old cache',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final account = _account();
        final local = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        account.fromPortable = true;
        expect(loader.matches(local, account), isFalse);
        loader.retainAccounts([account]);
        expect(local.data.wallet.value, isNull);
        local.release();
        final portable = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        expect(adapter.requests, hasLength(2));
        portable.release();
        loader.clear();
      });
    },
  );

  test('cards start together and a stalled wallet does not block listings', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      final pending = Completer<ResponseBody>();
      adapter.respond = (request) {
        if (request.uri.path.endsWith('/inventory/')) return pending.future;
        // Older pages have no embedded queries, so all groups must be fetched.
        if (request.uri.path == _listingPath) {
          return ResponseBody.fromString('<html></html>', 200);
        }
        return _success(request);
      };
      final lease = loader.acquire(_account(), wallet: true, listings: true);
      _flush(clock);
      expect(adapter.requests.map((r) => r.uri.path), [
        '/profiles/76561198000000001/inventory/',
        _listingPath,
        '/market/actions',
        '/market/actions',
        '/market/actions',
      ]);
      final categories = adapter.requests.skip(2).map((request) {
        expect(request.queryParameters['q'], 'QueryMyListings');
        final qp = jsonDecode(request.queryParameters['qp']);
        expect(qp[0], 0);
        expect(qp[1], 100);
        expect(qp[2]['bGetAllData'], isTrue);
        return qp[2]['category'];
      }).toList();
      expect(categories.first, 'active');
      expect(
        categories.skip(1),
        unorderedEquals(['onhold', 'pendingconfirmation']),
      );
      expect(lease.data.wallet.loading, isTrue);
      expect(lease.data.listings.value, isEmpty);
      expect(lease.data.listings.loading, isFalse);
      clock.elapse(const Duration(seconds: 12));
      _flush(clock);
      expect(lease.data.wallet.loading, isFalse);
      expect(lease.data.wallet.failed, isTrue);
      expect(lease.data.wallet.needsLogin, isFalse);
      expect(lease.data.wallet.value, isNull);
      expect(
        adapter.cancelled,
        contains('/profiles/76561198000000001/inventory/'),
      );
      expect(adapter.requests, hasLength(5), reason: 'No offline retry/login');
      lease.release();
      loader.clear();
    });
  });

  test(
    'last card subscriber leaving cancels HTTP; another view keeps it alive',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final pending = Completer<ResponseBody>();
        adapter.respond = (_) => pending.future;
        final account = _account();
        final first = loader.acquire(account, wallet: true, listings: false);
        final second = loader.acquire(
          _account(),
          wallet: true,
          listings: false,
        );
        _flush(clock);
        expect(identical(first.data, second.data), isTrue);
        expect(adapter.requests, hasLength(1));
        first.release();
        _flush(clock);
        expect(adapter.cancelled, isEmpty);
        second.release();
        _flush(clock);
        expect(adapter.cancelled, ['/profiles/76561198000000001/inventory/']);
        pending.complete(_success(adapter.requests.first));
        _flush(clock);
        expect(second.data.wallet.value, isNull);
        loader.clear();
      });
    },
  );

  test(
    'fresh reads reuse memory, manual retry bypasses it, expiry reloads',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        var lease = loader.acquire(_account(), wallet: true, listings: false);
        _flush(clock);
        lease.release();
        lease = loader.acquire(_account(), wallet: true, listings: false);
        _flush(clock);
        expect(adapter.requests, hasLength(1));
        lease.refresh();
        lease.refresh();
        _flush(clock);
        expect(adapter.requests, hasLength(2));
        lease.release();
        clock.elapse(const Duration(seconds: 31));
        lease = loader.acquire(_account(), wallet: true, listings: false);
        _flush(clock);
        expect(adapter.requests, hasLength(3));
        lease.release();
        loader.clear();
      });
    },
  );

  test(
    'failed refresh keeps recent values and reopening retries immediately',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        DashboardLease open() =>
            loader.acquire(_account(), wallet: true, listings: true);
        var lease = open();
        _flush(clock);
        final checkedAt = lease.data.wallet.checkedAt;
        clock.elapse(const Duration(seconds: 1));
        adapter.respond = (_) => throw TimeoutException('Offline');
        lease.refresh();
        _flush(clock);
        expect(lease.data.wallet.failed, isTrue);
        expect(lease.data.wallet.value?.balance, 12345);
        expect(lease.data.wallet.checkedAt, checkedAt);
        expect(lease.data.listings.failed, isTrue);
        expect(lease.data.listings.value, isEmpty);
        expect(lease.data.listings.checkedAt, checkedAt);
        lease.release();
        adapter.respond = _success;
        lease = open();
        _flush(clock);
        expect(adapter.requests, hasLength(6));
        expect(lease.data.wallet.failed, isFalse);
        expect(lease.data.listings.failed, isFalse);
        expect(lease.data.wallet.checkedAt, isNot(checkedAt));
        lease.release();
        loader.clear();
      });
    },
  );

  test(
    'expired or revoked sessions cannot reuse cached wallet or listings',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final account = _account()..session.refreshToken = null;
        final lease = loader.acquire(account, wallet: true, listings: true);
        _flush(clock);
        expect(lease.data.wallet.value?.balance, 12345);
        adapter.respond = (_) => _json({}, 401);
        lease.refresh();
        _flush(clock);
        expect(lease.data.wallet.needsLogin, isTrue);
        expect(lease.data.wallet.value, isNull);
        expect(lease.data.listings.value, isNull);
        expect(lease.data.wallet.checkedAt, isNull);
        expect(lease.data.listings.checkedAt, isNull);
        lease.release();
        loader.clear();
      });
    },
  );

  test(
    'returning from background refreshes old data and limits stale display',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        DashboardLease open() =>
            loader.acquire(_account(), wallet: true, listings: true);
        var lease = open();
        _flush(clock);
        lease.release();
        clock.elapse(const Duration(seconds: 31));
        adapter.respond = (_) => throw TimeoutException('Offline');
        lease = open();
        _flush(clock);
        expect(adapter.requests, hasLength(4));
        expect(lease.data.wallet.failed, isTrue);
        expect(lease.data.wallet.value?.balance, 12345);
        expect(lease.data.listings.value, isEmpty);
        clock.elapse(const Duration(minutes: 5));
        expect(lease.data.wallet.value, isNull);
        expect(lease.data.listings.value, isNull);
        expect(lease.data.wallet.checkedAt, isNull);
        expect(lease.data.listings.checkedAt, isNull);
        lease.release();
        loader.clear();
      });
    },
  );

  test(
    'source, credentials and language partition the bounded memory cache',
    () {
      fakeAsync((clock) {
        final (adapter, loader, api) = _loader(clock, maxEntries: 2);
        final account = _account();
        var lease = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        lease.release();
        final portable = _account()..fromPortable = true;
        lease = loader.acquire(portable, wallet: true, listings: false);
        _flush(clock);
        lease.release();
        final updated = _account()..session.accessToken = 'new-session';
        lease = loader.acquire(updated, wallet: true, listings: false);
        _flush(clock);
        lease.release();
        expect(adapter.requests, hasLength(3));
        // The least-recent inactive original entry was evicted.
        lease = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        expect(adapter.requests, hasLength(4));
        lease.release();
        api.steamLanguage = 'schinese';
        lease = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        expect(adapter.requests, hasLength(5));
        lease.release();
        loader.clear();
      });
    },
  );

  test('lock/clear removes balances and cancels outstanding reads', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      final first = loader.acquire(_account(), wallet: true, listings: false);
      _flush(clock);
      expect(first.data.wallet.value?.balance, 12345);
      adapter.respond = (_) => Completer<ResponseBody>().future;
      first.refresh();
      _flush(clock);
      loader.clear();
      _flush(clock);
      expect(first.data.wallet.value, isNull);
      expect(first.data.wallet.loading, isFalse);
      expect(
        adapter.cancelled,
        contains('/profiles/76561198000000001/inventory/'),
      );
      first.release();
    });
  });

  test(
    'startup token rotation retains fresh cache through account publication',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final account = _account();
        final initial = loader.acquire(account, wallet: true, listings: false);
        _flush(clock);
        account.session.accessToken = 'renewed-at-startup';
        loader.retainAccounts([account]);
        initial.release();
        final reopened = loader.acquire(
          _account()..session.accessToken = 'renewed-at-startup',
          wallet: true,
          listings: false,
        );
        _flush(clock);
        expect(reopened.data.wallet.value?.balance, 12345);
        expect(adapter.requests, hasLength(1));
        reopened.release();
        loader.clear();
      });
    },
  );

  test('session-key collisions retain one entry and cancel duplicate HTTP', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      final oldAccount = _account();
      final currentAccount = _account()..session.accessToken = 'renewed';
      adapter.respond = (_) => Completer<ResponseBody>().future;
      final old = loader.acquire(oldAccount, wallet: true, listings: false);
      final current = loader.acquire(
        currentAccount,
        wallet: true,
        listings: false,
      );
      _flush(clock);
      oldAccount.session.accessToken = 'renewed';
      final overlap = loader.acquire(
        currentAccount,
        wallet: true,
        listings: false,
      );
      _flush(clock);
      expect(
        identical(overlap.data, current.data),
        isTrue,
        reason: 'Exact session entry wins before publication re-keys others',
      );
      loader.retainAccounts([currentAccount]);
      _flush(clock);
      expect(adapter.cancelled, hasLength(1));
      expect(old.data.wallet.loading, isFalse);
      expect(current.data.wallet.loading, isTrue);
      final reopened = loader.acquire(
        currentAccount,
        wallet: true,
        listings: false,
      );
      _flush(clock);
      expect(identical(reopened.data, current.data), isTrue);
      expect(adapter.requests, hasLength(2));
      old.release();
      current.release();
      overlap.release();
      reopened.release();
      loader.clear();
    });
  });

  test('active cache overflow shrinks after views release their entries', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock, maxEntries: 2);
      final first = loader.acquire(_account(1), wallet: true, listings: false);
      final second = loader.acquire(_account(2), wallet: true, listings: false);
      final third = loader.acquire(_account(3), wallet: true, listings: false);
      _flush(clock);
      expect(first.data.wallet.value?.balance, 12345);
      first.release();
      expect(
        first.data.wallet.value,
        isNull,
        reason: 'Released overflow is evicted',
      );
      second.release();
      third.release();
      final reopened = loader.acquire(
        _account(1),
        wallet: true,
        listings: false,
      );
      _flush(clock);
      expect(adapter.requests, hasLength(4));
      reopened.release();
      loader.clear();
    });
  });

  test(
    'removing one account clears only that identity and later reads restart',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        final first = loader.acquire(
          _account(1),
          wallet: true,
          listings: false,
        );
        final second = loader.acquire(
          _account(2),
          wallet: true,
          listings: false,
        );
        _flush(clock);
        loader.retainAccounts([_account(2)]);
        expect(first.data.wallet.value, isNull);
        expect(second.data.wallet.value?.balance, 12345);
        first.release();
        second.release();
        final added = loader.acquire(
          _account(1),
          wallet: true,
          listings: false,
        );
        _flush(clock);
        expect(adapter.requests, hasLength(3));
        added.release();
        loader.clear();
      });
    },
  );

  test('two authentication failures share one renewal and persist it once', () {
    fakeAsync((clock) {
      var persisted = 0;
      final (adapter, loader, _) = _loader(
        clock,
        persist: (_) async {
          persisted++;
        },
      );
      final tokenResponse = Completer<ResponseBody>();
      final account = _account();
      adapter.respond = (request) {
        if (request.uri.path.contains('GenerateAccessTokenForApp')) {
          return tokenResponse.future;
        }
        if (account.session.accessToken == 'synthetic') return _json({}, 401);
        return _success(request);
      };
      final lease = loader.acquire(account, wallet: true, listings: true);
      _flush(clock);
      expect(adapter.requests, hasLength(3));
      final bytes = (ProtoWriter()..writeString(1, 'renewed')).toBytes();
      tokenResponse.complete(ResponseBody.fromBytes(bytes, 200));
      _flush(clock);
      expect(persisted, 1);
      expect(account.session.accessToken, 'renewed');
      expect(lease.data.wallet.value?.balance, 12345);
      expect(lease.data.listings.value, isEmpty);
      lease.release();
      final reopened = loader.acquire(
        _account()..session.accessToken = 'renewed',
        wallet: true,
        listings: true,
      );
      _flush(clock);
      expect(adapter.requests, hasLength(5));
      reopened.release();
      loader.clear();
    });
  });

  test('renewal network failure is unavailable, not a request to re-login', () {
    fakeAsync((clock) {
      final (adapter, loader, _) = _loader(clock);
      adapter.respond = (request) =>
          request.uri.path.contains('GenerateAccessTokenForApp')
          ? throw DioException(
              requestOptions: request,
              type: DioExceptionType.connectionTimeout,
            )
          : _json({}, 401);
      final lease = loader.acquire(_account(), wallet: true, listings: true);
      _flush(clock);
      expect(adapter.requests, hasLength(3));
      expect(lease.data.wallet.failed, isTrue);
      expect(lease.data.wallet.needsLogin, isFalse);
      expect(lease.data.listings.needsLogin, isFalse);
      adapter.respond = _success;
      lease.refresh();
      _flush(clock);
      expect(lease.data.wallet.value?.balance, 12345);
      lease.release();
      loader.clear();
    });
  });

  test(
    'listing pagination uses one deadline and cancellation reaches next page',
    () {
      fakeAsync((clock) {
        final (adapter, loader, _) = _loader(clock);
        adapter.respond = (request) {
          if (request.uri.path == _listingPath) {
            return _listingPage(
              request,
              categories: ['onhold', 'pendingconfirmation'],
            );
          }
          if (jsonDecode(request.queryParameters['qp'])[0] == 0) {
            return _json({
              'data': {
                'eResult': 1,
                'cTotal': 2,
                'rgItems': [
                  {
                    'listing': {
                      'listingid': '123',
                      'active': true,
                      'asset': {'appid': 730},
                    },
                    'description': {'appid': 730, 'name': 'Synthetic'},
                  },
                ],
              },
            });
          }
          return Completer<ResponseBody>().future;
        };
        final lease = loader.acquire(_account(), wallet: false, listings: true);
        _flush(clock);
        expect(adapter.requests.map((r) => r.uri.path), [
          _listingPath,
          '/market/actions',
          '/market/actions',
        ]);
        expect(jsonDecode(adapter.requests.last.queryParameters['qp']), [
          1,
          100,
          {'category': 'active', 'bGetAllData': true},
        ]);
        final tokens = adapter.requests.map((r) => r.cancelToken).toSet();
        expect(tokens, hasLength(1));
        expect(tokens.single, isNotNull);
        clock.elapse(const Duration(seconds: 12));
        _flush(clock);
        expect(lease.data.listings.loading, isFalse);
        expect(
          lease.data.listings.value,
          isNull,
          reason: 'Partial counts are not complete counts',
        );
        expect(adapter.cancelled, hasLength(3));
        lease.release();
        loader.clear();
      });
    },
  );

  test(
    'HTML redirects keep scope while an unrelated request stays uncancelled',
    () {
      fakeAsync((clock) {
        final (adapter, loader, api) = _loader(clock);
        adapter.respond = (request) => request.uri.path == '/market/'
            ? ResponseBody.fromString(
                '',
                302,
                headers: {
                  'location': ['/market/eligibilitycheck'],
                },
              )
            : Completer<ResponseBody>().future;
        final scoped = SteamRequestScope();
        Object? error;
        scoped.run(() => api.communityGetText('/market/')).catchError((
          Object e,
        ) {
          error = e;
          return '';
        });
        api.communityGetJson('/unrelated', {}).ignore();
        _flush(clock);
        scoped.cancel();
        _flush(clock);
        expect(error, isA<DioException>());
        expect(
          adapter.cancelled,
          containsAll(['/market/', '/market/eligibilitycheck']),
        );
        expect(adapter.cancelled, isNot(contains('/unrelated')));
        expect(
          adapter.requests
              .singleWhere((r) => r.uri.path == '/unrelated')
              .cancelToken,
          isNull,
        );
        loader.clear();
      });
    },
  );
}
