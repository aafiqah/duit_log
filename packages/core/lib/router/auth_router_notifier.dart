import 'dart:async';

import 'package:flutter/foundation.dart';

/// Authentication status understood by the router.
enum AuthRouterStatus { unknown, authenticated, unauthenticated }

/// Resolves an application-specific state into a router status.
///
/// Returning null means the authentication status has not changed.
typedef AuthStatusResolver<T> = AuthRouterStatus? Function(T state);

/// Listens to an application state stream and notifies GoRouter
/// when the authentication status changes.
class AuthRouterNotifier<T> extends ChangeNotifier {
  AuthRouterNotifier({
    required Stream<T> stateChanges,
    required T initialState,
    required AuthStatusResolver<T> resolveStatus,
  }) : _resolveStatus = resolveStatus {
    _status = resolveStatus(initialState) ?? AuthRouterStatus.unknown;

    _subscription = stateChanges.listen(_onStateChanged);
  }

  final AuthStatusResolver<T> _resolveStatus;

  late final StreamSubscription<T> _subscription;

  AuthRouterStatus _status = AuthRouterStatus.unknown;

  AuthRouterStatus get status => _status;

  bool get isAuthenticated => _status == AuthRouterStatus.authenticated;

  bool get isUnauthenticated => _status == AuthRouterStatus.unauthenticated;

  bool get isInitialized => _status != AuthRouterStatus.unknown;

  void _onStateChanged(T state) {
    final nextStatus = _resolveStatus(state);

    // Keep the previous authentication status when the resolver
    // returns null, such as during loading or password reset.
    if (nextStatus == null || nextStatus == _status) return;

    _status = nextStatus;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
