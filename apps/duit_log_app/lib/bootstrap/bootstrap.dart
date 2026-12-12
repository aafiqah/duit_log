import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'dependencies.dart';

Future<void> bootstrap(
  Future<void> Function() builder,
) async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await setupDependencies();

  await builder();
}