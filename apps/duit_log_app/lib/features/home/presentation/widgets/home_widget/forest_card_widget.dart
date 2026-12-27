import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

class ForecastCardWidget extends StatelessWidget {
  const ForecastCardWidget({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final c = theme.colorScheme;
    return CardShellWidgets(
      theme: theme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Next month forecast',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Icon(Icons.trending_up_rounded, color: c.secondary),
            ],
          ),
          const SizedBox(height: 15),
          const _InfoLine(label: 'Upcoming bills', value: 'RM1,450.00'),
          const SizedBox(height: 10),
          const _InfoLine(label: 'Upcoming payments', value: '8 items'),
          const SizedBox(height: 10),
          _InfoLine(label: 'Total overdue', value: 'RM193.28', valueColor: c.error),
          const SizedBox(height: 15),
          Divider(color: c.surfaceVariant, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Remaining after commitments',
                  style: theme.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant),
                ),
              ),
              Text(
                'RM1,651.25',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: c.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value, this.valueColor});
  final String label, value;
  final Color? valueColor;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ),
      Text(
        value,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: valueColor, fontWeight: FontWeight.w600),
      ),
    ],
  );
}