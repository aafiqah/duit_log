
import 'dart:async';

import 'package:core/router/index.dart';
import 'package:duit_log_app/app/app_router.dart';
import 'package:duit_log_app/features/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  group('AppRouter authentication redirects', () {
    late StreamController<AuthState> stateController;
    late AuthRouterNotifier<AuthState> authNotifier;
    late GoRouter router;

    Future<void> pumpRouter(
      WidgetTester tester, {
      required AuthState initialState,
    }) async {
      stateController = StreamController<AuthState>.broadcast();

      authNotifier = AuthRouterNotifier<AuthState>(
        stateChanges: stateController.stream,
        initialState: initialState,
        resolveStatus: _resolveAuthStatus,
      );

      router = AppRouter.create(authNotifier: authNotifier);

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
        ),
      );

      await tester.pumpAndSettle();
    }

    Future<void> disposeRouter() async {
      router.dispose();
      authNotifier.dispose();
      await stateController.close();
    }

    testWidgets(
      'shows Splash when authentication status is unknown',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: AuthState.initial(),
        );

        expect(find.text('Loading...'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects unauthenticated users to Login',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.unauthenticated,
          ),
        );

        expect(find.text('Login'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects authenticated users to Home',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        expect(find.text('Duit Log'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'allows unauthenticated users to access Register',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.unauthenticated,
          ),
        );

        router.go('/register');
        await tester.pumpAndSettle();

        expect(find.text('Register'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'allows unauthenticated users to access Forgot Password',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.unauthenticated,
          ),
        );

        router.go('/forgot-password');
        await tester.pumpAndSettle();

        expect(find.text('Forgot Password'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects authenticated users away from Login',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        router.go('/login');
        await tester.pumpAndSettle();

        expect(find.text('Duit Log'), findsOneWidget);
        expect(find.text('Login'), findsNothing);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects authenticated users away from Register',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        router.go('/register');
        await tester.pumpAndSettle();

        expect(find.text('Duit Log'), findsOneWidget);
        expect(find.text('Register'), findsNothing);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects authenticated users away from Forgot Password',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        router.go('/forgot-password');
        await tester.pumpAndSettle();

        expect(find.text('Duit Log'), findsOneWidget);
        expect(find.text('Forgot Password'), findsNothing);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects to Home when authentication changes to authenticated',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.unauthenticated,
          ),
        );

        expect(find.text('Login'), findsOneWidget);

        stateController.add(
          const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('Duit Log'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'redirects to Login when authentication changes to unauthenticated',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: const AuthState(
            status: AuthStatus.authenticated,
          ),
        );

        expect(find.text('Duit Log'), findsOneWidget);

        stateController.add(
          const AuthState(
            status: AuthStatus.unauthenticated,
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('Login'), findsOneWidget);

        await disposeRouter();
      },
    );

    testWidgets(
      'remains on Splash while authentication status is unknown',
      (tester) async {
        await pumpRouter(
          tester,
          initialState: AuthState.initial(),
        );

        stateController.add(AuthState.initial());

        await tester.pumpAndSettle();

        expect(find.text('Loading...'), findsOneWidget);

        await disposeRouter();
      },
    );
  });
}

AuthRouterStatus? _resolveAuthStatus(AuthState state) {
  return switch (state.status) {
    AuthStatus.authenticated => AuthRouterStatus.authenticated,
    AuthStatus.unauthenticated => AuthRouterStatus.unauthenticated,
    AuthStatus.unknown => null,
  };
}
