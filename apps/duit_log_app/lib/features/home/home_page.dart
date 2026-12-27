import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/index.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppbarWidget(
        hasBackButton: false,
        hasNotification: true,
        hasSwitchLanguange: true,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good Morning', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
            Text('Dashboard'),
          ],
        ),
      ),
      body: Center(child: Text('Duit Log')),
    );
  }
}
