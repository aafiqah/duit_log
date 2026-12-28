import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'index.dart';

Future<void> bootstrap(Future<void> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: 'config.env');

  await setupDependencies();

  await builder();
}
