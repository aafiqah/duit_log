import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

class OverdueCardWidget extends StatelessWidget {
  const OverdueCardWidget({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final c = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.errorContainer.withValues(alpha: .48),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.error.withValues(alpha: .28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: c.error, borderRadius: BorderRadius.circular(13)),
                child: Icon(Icons.warning_amber_rounded, color: c.onError),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Overdue payment',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: c.onErrorContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              PillWidgets(text: 'RM193.28', background: c.error, foreground: c.onError),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'You have outstanding payments that need your attention.',
            style: theme.textTheme.bodySmall?.copyWith(color: c.onErrorContainer),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: c.error,
                  foregroundColor: c.onError,
                  visualDensity: VisualDensity.compact,
                ),
                child: const Text('Pay now'),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: c.onErrorContainer,
                  visualDensity: VisualDensity.compact,
                ),
                child: const Text('View details'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
