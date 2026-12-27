import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

class RecentTransactionsWidget extends StatelessWidget {
  const RecentTransactionsWidget({super.key, required this.theme});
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
                'Recent transactions',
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
              child: Text('View history'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const _TransactionRow(
          icon: Icons.shopping_bag_rounded,
          iconBg: Color(0xFFDCFCE7),
          iconColor: Color(0xFF15803D),
          title: 'Groceries · Jaya Grocer',
          time: 'Today, 10:42 AM',
          amount: '-RM128.50',
        ),
        const SizedBox(height: 12),
        const _TransactionRow(
          icon: Icons.payments_rounded,
          iconBg: Color(0xFFDCE1FF),
          iconColor: Color(0xFF374475),
          title: 'Salary · TechCorp',
          time: 'Yesterday, 9:00 AM',
          amount: '+RM3,544.75',
          positive: true,
        ),
        const SizedBox(height: 12),
        const _TransactionRow(
          icon: Icons.local_cafe_rounded,
          iconBg: Color(0xFFEADDFF),
          iconColor: Color(0xFF5A00C6),
          title: 'Starbucks Reserve',
          time: '24 Oct 2023',
          amount: '-RM18.90',
        ),
      ],
    ),
  );
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.time,
    required this.amount,
    this.positive = false,
  });
  final IconData icon;
  final Color iconBg, iconColor;
  final String title, time, amount;
  final bool positive;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                time,
                style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          amount,
          style: t.textTheme.labelMedium?.copyWith(
            color: positive ? const Color(0xFF15803D) : t.colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}