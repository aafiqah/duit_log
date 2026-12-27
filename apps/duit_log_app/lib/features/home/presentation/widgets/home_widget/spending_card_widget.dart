import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

class SpendingCardWidget extends StatelessWidget {
  const SpendingCardWidget({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final c = theme.colorScheme;
    const values = [0.42, 0.84, 0.62, 0.34];
    return CardShellWidgets(
      theme: theme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Monthly spending',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            'Weekly cash flow overview',
            style: theme.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(
                values.length,
                (i) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: values[i],
                              widthFactor: .62,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: i == 1 ? c.secondary : c.secondaryFixed,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'W${i + 1}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: i == 1 ? c.secondary : c.onSurfaceVariant,
                            fontWeight: i == 1 ? FontWeight.w700 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Divider(color: c.surfaceVariant, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Avg. daily spend',
                  style: theme.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant),
                ),
              ),
              Text(
                'RM35.28',
                style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}