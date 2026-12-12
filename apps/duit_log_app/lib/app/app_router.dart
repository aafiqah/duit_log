import 'package:core/router/index.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/index.dart';
import 'index.dart';

abstract final class AppRouter {
  static GoRouter create({
    required AuthRouterNotifier<AuthState> authNotifier,
  }) {
    return GoRouter(
      initialLocation: AppRoutes.splash,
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
          builder: (context, state) => const _PlaceholderPage(
            title: 'Loading...',
          ),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const _PlaceholderPage(
            title: 'Login',
          ),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => const _PlaceholderPage(
            title: 'Register',
          ),
        ),
        GoRoute(
          path: AppRoutes.forgotPassword,
          builder: (context, state) => const _PlaceholderPage(
            title: 'Forgot Password',
          ),
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomePage(),
        ),
      ],
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(title),
      ),
    );
  }
}
