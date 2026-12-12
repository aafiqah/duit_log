import 'package:flutter/material.dart';
import '../colors/index.dart';
import '../typography/index.dart';
import '../tokens/index.dart';

abstract final class DuitLogTheme {
  static ThemeData get light => _buildTheme(
        colorScheme: DuitLogColorScheme.light,
        scaffoldBackgroundColor: DuitLogColors.background,
        cardColor: DuitLogColors.surfaceContainerLowest,
        cardBorderColor: DuitLogColors.cardBorder,
        chipBackgroundColor: DuitLogColors.secondaryFixed,
        chipTextColor: DuitLogColors.onSecondaryFixed,
      );

  static ThemeData get dark => _buildTheme(
        colorScheme: DuitLogColorScheme.dark,
        scaffoldBackgroundColor: DuitLogColors.darkBackground,
        cardColor: DuitLogColors.darkSurfaceContainerLow,
        cardBorderColor: DuitLogColors.darkCardBorder,
        chipBackgroundColor: DuitLogColors.darkSecondaryContainer,
        chipTextColor: DuitLogColors.darkOnSecondaryContainer,
      );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color cardColor,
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
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textTheme: textTheme,
      fontFamily: DuitLogTypography.fontFamily,
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: cardBorderColor, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: DuitLogTypography.labelMd,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: DuitLogTypography.labelMd,
          side: BorderSide(color: colorScheme.outlineVariant, width: 1),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(color: cardBorderColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(color: cardBorderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(color: colorScheme.secondary, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: chipBackgroundColor,
        labelStyle: DuitLogTypography.labelSm.copyWith(color: chipTextColor),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.pill),
        side: BorderSide.none,
      ),
    );
  }
}
