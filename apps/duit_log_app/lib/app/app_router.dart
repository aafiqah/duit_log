import 'package:core/router/index.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/index.dart';
import 'index.dart';

abstract final class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _rootNavigatorHome = GlobalKey<NavigatorState>(
    debugLabel: 'shellHome',
  );

  static GoRouter create({
    required AuthRouterNotifier<AuthState> authNotifier,
  }) {
    return GoRouter(
      initialLocation: AuthRoutes.splash,
      debugLogDiagnostics: kDebugMode,
      refreshListenable: authNotifier,
      navigatorKey: _rootNavigatorKey,

      redirect: (context, state) {
        final status = authNotifier.status;
        final location = state.matchedLocation;

        final isSplash = location == AuthRoutes.splash;
        final isResetPassword = location == AuthRoutes.resetPassword;

        final isAuthRoute =
            location == AuthRoutes.auth ||
            location.startsWith('${AuthRoutes.auth}/');

        // Wait for authentication status.
        if (status == AuthRouterStatus.unknown) {
          return (isSplash || isResetPassword) ? null : AuthRoutes.splash;
        }

        // Unauthenticated users.
        if (status == AuthRouterStatus.unauthenticated) {
          if (isAuthRoute || isResetPassword) return null;

          return AuthRoutes.auth;
        }

        // Authenticated users.
        if (status == AuthRouterStatus.authenticated) {
          if (isSplash || isAuthRoute) {
            return HomeRoutes.home;
          }
        }

        return null;
      },

      routes: [
        // Splash
        GoRoute(
          path: AuthRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),

        // Authentication
        ...buildAuthRoutes(),
        GoRoute(
          path: AuthRoutes.resetPassword,
          builder: (context, state) => const ResetPasswordPage(),
        ),

        // Main navigation
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainWrapper(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _rootNavigatorHome,
              routes: [...buildHomeRoutes(rootNavigatorKey: _rootNavigatorKey)],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: TransactionRoutes.transactions,
                  builder: (context, state) => const TransactionsPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: BudgetRoutes.budget,
                  builder: (context, state) => const BudgetPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: ProfileRoutes.profile,
                  builder: (context, state) => const ProfilePage(),
                ),
              ],
            ),
          ],
        ),
      ],

      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 16),
              const Text('Page not found'),
              const SizedBox(height: 8),
              Text(
                state.error?.toString() ??
                    'The requested page could not be found.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
