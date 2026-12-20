import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'bootstrap/index.dart';

Future<void> main() async {
  await bootstrap(() async {
    runApp(const DuitLogApp());
  });
}
