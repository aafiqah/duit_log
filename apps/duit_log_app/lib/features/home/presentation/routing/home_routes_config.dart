import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/index.dart';
import '../../../index.dart';

List<RouteBase> buildHomeRoutes({
  required GlobalKey<NavigatorState> rootNavigatorKey,
}) {
  return [
    ShellRoute(
      builder: (context, state, child) => HomeProviders(child: child),
      routes: [
        GoRoute(
          path: HomeRoutes.home,
          builder: (context, state) => const HomePage(),
          routes: [
            GoRoute(
              path: HomeRoutes.addBill,
              name: HomeRoutes.addBill,
              parentNavigatorKey: rootNavigatorKey,
              builder: (context, state) => const AddBillPage(),
            ),
          ],
        ),
      ],
    ),
  ];
}
