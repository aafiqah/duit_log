import 'package:design_system/index.dart' as ds;
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData get light => ds.DuitLogTheme.light;
  static ThemeData get dark => ds.DuitLogTheme.dark;
}
