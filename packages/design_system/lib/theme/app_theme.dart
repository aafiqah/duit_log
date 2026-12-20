
import 'package:material_ui/material_ui.dart';
import '../colors/index.dart';
import '../typography/index.dart';
import '../tokens/index.dart';

abstract final class DuitLogTheme {
  static ThemeData get light => _buildTheme(
        colorScheme: DuitLogColorScheme.light,
        cardBorderColor: DuitLogColors.cardBorder,
        chipBackgroundColor: DuitLogColors.secondaryFixed,
        chipTextColor: DuitLogColors.onSecondaryFixed,
      );

  static ThemeData get dark => _buildTheme(
        colorScheme: DuitLogColorScheme.dark,
        cardBorderColor: DuitLogColors.darkCardBorder,
        chipBackgroundColor: DuitLogColors.darkSecondaryContainer,
        chipTextColor: DuitLogColors.darkOnSecondaryContainer,
      );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color cardBorderColor,
    required Color chipBackgroundColor,
    required Color chipTextColor,
  }) {
    final textTheme = DuitLogTypography.textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      fontFamily: DuitLogTypography.fontFamily,

      // Card
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(
            color: cardBorderColor,
            width: 1,
          ),
        ),
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: DuitLogTypography.labelLarge,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.button,
          ),
          elevation: 0,
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          textStyle: DuitLogTypography.labelLarge,
          side: BorderSide(
            color: colorScheme.outlineVariant,
            width: 1,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.button,
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        hintStyle: DuitLogTypography.bodyLarge.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        labelStyle: DuitLogTypography.bodyLarge.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.error,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.error,
            width: 1.5,
          ),
        ),
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: chipBackgroundColor,
        labelStyle: DuitLogTypography.labelMedium.copyWith(
          color: chipTextColor,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.pill,
        ),
        side: BorderSide.none,
      ),
    );
  }
}
