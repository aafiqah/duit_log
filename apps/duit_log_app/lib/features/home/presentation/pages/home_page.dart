import 'package:design_system/index.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/index.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../l10n/index.dart';
import '../../index.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final month = MaterialLocalizations.of(context).formatMonthYear(DateTime.now());
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppbarWidgets(
        hasBackButton: false,
        hasNotification: true,
        hasSwitchLanguange: true,
        centerTitle: true,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Assets.images.appLogo.image(
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.account_balance_wallet_rounded,
                      color: Colors.white,
                      size: 30,
                    );
                  },
                ),
              ),
            ),
            Text(
              local.appTitleShort,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(HomeRoutes.addBill),
        backgroundColor: colors.secondary,
        foregroundColor: colors.onSecondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.add_rounded, size: 28),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
        children: [
          MonthBarWidget(month: month),
          const SizedBox(height: 16),
          OverdueCardWidget(theme: theme),
          const SizedBox(height: 16),
          BalanceCardWidget(theme: theme),
          const SizedBox(height: 16),
          ForecastCardWidget(theme: theme),
          const SizedBox(height: 16),
          SpendingCardWidget(theme: theme),
          const SizedBox(height: 16),
          UpcomingBillsCardWidget(theme: theme),
          const SizedBox(height: 16),
          RecentTransactionsWidget(theme: theme),
        ],
      ),
    );
  }
}
