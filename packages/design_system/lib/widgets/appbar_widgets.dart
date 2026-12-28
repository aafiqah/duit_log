import 'package:duit_log_app/features/auth/presentation/cubit/index.dart';
import 'package:duit_log_app/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../index.dart';

import 'package:go_router/go_router.dart';

class AppbarWidgets extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leading;
  final bool hasBackButton;
  final bool hasNotification;
  final bool hasSwitchLanguange;
  final Widget? title;
  final bool? centerTitle;
  final Color? backgroundColor;
  final Color? surfaceTintColor;

  const AppbarWidgets({
    super.key,
    this.leading,
    required this.hasBackButton,
    required this.hasNotification,
    required this.hasSwitchLanguange,
    this.title,
    this.centerTitle,
    this.backgroundColor,
    this.surfaceTintColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<SwitchLanguageCubit, SwitchLanguageState>(
      builder: (context, switchLanguageState) {
        final isEnglish = switchLanguageState.locale.languageCode == 'en';
        return AppBar(
          leading: hasBackButton
              ? IconButton(
                  padding: const EdgeInsets.only(left: 10),
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded, size: 30),
                )
              : leading,
          centerTitle: centerTitle,
          title: title,
          actions: [
            if (hasNotification) ...[
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: DuitLogColors.surfaceContainerLow,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: DuitLogColors.outlineVariant.withValues(alpha: 0.6),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: DuitLogColors.onTertiaryContainer.withValues(alpha: 0.05),
                          offset: const Offset(0, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded, size: 21),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),

                  // Notification indicator
                  Positioned(
                    top: 6,
                    right: 4,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: DuitLogColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: theme.scaffoldBackgroundColor, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 10),
            ],
            if (hasSwitchLanguange) ...[
              SwitchLanguagePills(
                isSelected: [isEnglish, !isEnglish],
                onPressed: (index) {
                  final locale = index == 0 ? const Locale('en') : const Locale('ms');
                  context.read<SwitchLanguageCubit>().switchLanguage(locale);
                },
                children: [
                  Assets.images.enLanguange.image(width: 27, height: 13),
                  Assets.images.msLanguange.image(width: 27, height: 13),
                ],
              ),
              SizedBox(width: 10),
            ],
          ],
          backgroundColor: backgroundColor,
          surfaceTintColor: surfaceTintColor,
        );
      },
    );
  }
}
