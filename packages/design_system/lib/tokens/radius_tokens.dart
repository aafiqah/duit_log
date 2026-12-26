import 'package:material_ui/material_ui.dart';

abstract final class AppRadius {
  static const double sm = 4.0;       // 0.25rem
  static const double defaultRadius = 8.0; // 0.5rem
  static const double md = 12.0;      // 0.75rem
  static const double lg = 16.0;      // 1rem (Buttons, Inputs, Cards)
  static const double xl = 24.0;      // 1.5rem
  static const double full = 9999.0;  // Pills / Chips

  static final BorderRadius card = BorderRadius.circular(lg);
  static final BorderRadius button = BorderRadius.circular(lg);
  static final BorderRadius input = BorderRadius.circular(lg);
  static final BorderRadius pill = BorderRadius.circular(full);
}