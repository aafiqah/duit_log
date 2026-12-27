import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

class UpcomingBillsCardWidget extends StatelessWidget {
  const UpcomingBillsCardWidget({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) => CardShellWidgets(
    theme: theme,
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Upcoming bills',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.secondary,
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
              ),
              child: Text('See all'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const _BillRow(
          icon: Icons.directions_car_rounded,
          iconBg: Color(0xFFEADDFF),
          title: 'Myvi car loan',
          due: 'Due in 2 days',
          amount: 'RM669.00',
          status: 'Pending',
          statusColor: Color(0xFF92400E),
          statusBg: Color(0xFFFEF3C7),
        ),
        const SizedBox(height: 8),
        const _BillRow(
          icon: Icons.school_rounded,
          iconBg: Color(0xFFDCE1FF),
          title: 'PTPTN',
          due: 'Due in 5 days',
          amount: 'RM170.49',
          status: 'Pending',
          statusColor: Color(0xFF92400E),
          statusBg: Color(0xFFFEF3C7),
        ),
        const SizedBox(height: 8),
        const _BillRow(
          icon: Icons.two_wheeler_rounded,
          iconBg: Color(0xFFE4E0F5),
          title: 'Motorcycle',
          due: 'Due in 7 days',
          amount: 'RM225.04',
          status: 'Scheduled',
          statusColor: Color(0xFF166534),
          statusBg: Color(0xFFDCFCE7),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton.tonal(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.surfaceContainer,
              foregroundColor: theme.colorScheme.onSurface,
            ),
            child: const Text('Pay all upcoming'),
          ),
        ),
      ],
    ),
  );
}

class _BillRow extends StatelessWidget {
  const _BillRow({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.due,
    required this.amount,
    required this.status,
    required this.statusColor,
    required this.statusBg,
  });
  final IconData icon;
  final Color iconBg, statusColor, statusBg;
  final String title, due, amount, status;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: c.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.outlineVariant.withValues(alpha: .45)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: c.onSecondaryFixed, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  due,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 3),
              PillWidgets(text: status, background: statusBg, foreground: statusColor, small: true),
            ],
          ),
        ],
      ),
    );
  }
}
