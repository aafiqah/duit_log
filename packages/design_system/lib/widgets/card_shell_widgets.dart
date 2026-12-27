import 'package:material_ui/material_ui.dart';

class CardShellWidgets extends StatelessWidget {
  const CardShellWidgets({super.key, required this.theme, required this.child});
  final ThemeData theme;
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: theme.colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: .65)),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.primary.withValues(alpha: .035),
          blurRadius: 12,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: child,
  );
}