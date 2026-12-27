import 'package:material_ui/material_ui.dart';

class BalanceCardWidget extends StatelessWidget {
  const BalanceCardWidget({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final c = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c.primary, c.primaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: c.primary.withValues(alpha: .16),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available balance',
                      style: theme.textTheme.bodySmall?.copyWith(color: c.inversePrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'RM3,101.25',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: c.onPrimary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.account_balance_wallet_rounded, color: c.inversePrimary, size: 27),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: c.inversePrimary.withValues(alpha: .25), height: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _BalanceMetric(
                  label: 'Monthly income',
                  value: 'RM3,544.75',
                  icon: Icons.arrow_downward_rounded,
                  iconColor: const Color(0xFF86EFAC),
                  theme: theme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _BalanceMetric(
                  label: 'Monthly expenses',
                  value: 'RM1,093.50',
                  icon: Icons.arrow_upward_rounded,
                  iconColor: const Color(0xFFFDA4AF),
                  theme: theme,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BalanceMetric extends StatelessWidget {
  const _BalanceMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.theme,
  });
  final String label, value;
  final IconData icon;
  final Color iconColor;
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final c = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 16),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(color: c.inversePrimary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        FittedBox(
          alignment: Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              color: c.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
