import 'package:material_ui/material_ui.dart';

class MonthBarWidget extends StatelessWidget {
  const MonthBarWidget({super.key, required this.month});
  final String month;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: c.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.outlineVariant.withValues(alpha: .65)),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_month_rounded, color: c.secondary, size: 20),
          const SizedBox(width: 9),
          Expanded(
            child: Text(month, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.expand_more_rounded, size: 18),
            label: const Text('Change'),
            style: TextButton.styleFrom(foregroundColor: c.secondary, padding: EdgeInsets.zero),
          ),
        ],
      ),
    );
  }
}