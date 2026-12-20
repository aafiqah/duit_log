import 'package:core/router/index.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/index.dart';
import 'index.dart';

abstract final class AppRouter {
  static final _rootNavigatorHome = GlobalKey<NavigatorState>(
    debugLabel: 'shellHome',
  );

  static GoRouter create({
    required AuthRouterNotifier<AuthState> authNotifier,
  }) {
    return GoRouter(
      initialLocation: AppRoutes.splash,
      debugLogDiagnostics: kDebugMode,
      refreshListenable: authNotifier,
      redirect: (context, state) {
        final status = authNotifier.status;
        final location = state.matchedLocation;
        final isSplash = location == AppRoutes.splash;
        final isAuthRoute = {
          AppRoutes.login,
          AppRoutes.register,
          AppRoutes.forgotPassword,
        }.contains(location);

        // Wait until the initial authentication status is resolved.
        if (status == AuthRouterStatus.unknown) {
          return isSplash ? null : AppRoutes.splash;
        }

        // Unauthenticated users can only access authentication pages.
        if (status == AuthRouterStatus.unauthenticated) {
          if (isAuthRoute) return null;

          return AppRoutes.login;
        }

        // Authenticated users should not access authentication pages.
        if (status == AuthRouterStatus.authenticated) {
          if (isSplash || isAuthRoute) {
            return AppRoutes.home;
          }
        }

        return null;
      },
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const SignInPage(),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => const SignUpPage(),
        ),
        GoRoute(
          path: AppRoutes.forgotPassword,
          builder: (context, state) => const ForgotPasswordPage(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainWrapper(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _rootNavigatorHome,
              initialLocation: AppRoutes.home,
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (context, state) => const HomePage(),
                ),
              ],
            ),
            // StatefulShellBranch(
            //   navigatorKey: _rootNavigatorHome,
            //   initialLocation: AppRoutes.home,
            //   routes: [
            //     // GoRoute(
            //     //   path: AppRoutes.transactions,
            //     //   builder: (context, state) => const TransactionsPage(),
            //     //   routes: [
            //     //     GoRoute(
            //     //       path: AppRoutes.transactionDetail,
            //     //       builder: (context, state) {
            //     //         final id = state.pathParameters['id']!;
            //     //         return TransactionDetailPage(id: id);
            //     //       },
            //     //     ),
            //     //     GoRoute(
            //     //       path: AppRoutes.addTransaction,
            //     //       builder: (context, state) =>
            //     //           const AddTransactionPage(),
            //     //     ),
            //     //   ],
            //     // ),
            //   ],
            // ),
            // StatefulShellBranch(
            //   routes: [
            //     // GoRoute(
            //     //   path: AppRoutes.budget,
            //     //   builder: (context, state) => const BudgetPage(),
            //     // ),
            //   ],
            // ),
            // StatefulShellBranch(
            //   routes: [
            //     // GoRoute(
            //     //   path: AppRoutes.profile,
            //     //   builder: (context, state) => const ProfilePage(),
            //     // ),
            //   ],
            // ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
