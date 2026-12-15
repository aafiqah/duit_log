import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static const _tagline = 'Your Money. Your Plans. Your Control.';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // App Logo
              SizedBox(
                height: size.height * 0.15,
                child: Assets.images.appLogo.image(),
              ),

              const SizedBox(height: 24),

              // App Name
              Text(
                'Duit Log',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 8),

              // Tagline
              Text(
                _tagline,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 0.2,
                ),
              ),

              const Spacer(),

              // Loading Indicator
              SizedBox(
                width: size.width * 0.6,
                height: 5,
                child: LinearProgressIndicator(
                  color: colorScheme.primary,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Preparing your experience...',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
