import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/index.dart';
import '../../../index.dart';

GoRoute _onboardingPage(String name, Widget Function(GoRouterState state) build, {String? path}) {
  return GoRoute(path: path ?? name.split('/').last, name: name, builder: (context, state) => build(state));
}

List<RouteBase> buildAuthRoutes() {
  return [
    ShellRoute(
      builder: (context, state, child) => AuthProviders(child: child),
      routes: [
        GoRoute(
          path: AuthRoutes.auth,
          builder: (context, state) => const SignInPage(),
          routes: [
            _onboardingPage(
              AuthRoutes.register,
              (_) => const SignUpPage(),
            ),
            _onboardingPage(
              AuthRoutes.forgotPassword,
              (_) => const ForgotPasswordPage(),
            ),
          ],
        ),
      ],
    ),
  ];
}
