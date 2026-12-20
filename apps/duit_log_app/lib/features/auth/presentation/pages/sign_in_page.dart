import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../l10n/index.dart';
import '../../index.dart';
import '../cubit/index.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    context.read<AuthBloc>().add(
      AuthEvent.signInRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  void _showComingSoon(
    String feature,
    SwitchLanguageState switchLanguageState,
  ) {
    final isEnglish = switchLanguageState.locale.languageCode == 'en';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEnglish
              ? '$feature authentication is coming soon.'
              : 'Pengesahan $feature akan datang tidak lama lagi.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final local = AppLocalizations.of(context)!;

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;

        if (message == null || message.isEmpty) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
      builder: (context, state) {
        final isLoading = state.operation == AuthOperation.signingIn;

        return Scaffold(
          backgroundColor: theme.colorScheme.surface,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BlocBuilder<
                              SwitchLanguageCubit,
                              SwitchLanguageState
                            >(
                              builder: (context, switchLanguageState) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  spacing: 16,
                                  children: [
                                    __buildLanguage(switchLanguageState),
                                    _buildBrand(theme, local),
                                    _buildWelcomeHeader(theme, local),
                                    _buildLoginForm(
                                      theme: theme,
                                      isLoading: isLoading,
                                      local: local,
                                      switchLanguageState: switchLanguageState,
                                    ),
                                  ],
                                );
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 15),
                              child: _buildSignUpFooter(theme, local),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Switch Language
  // ---------------------------------------------------------------------------
  Widget __buildLanguage(SwitchLanguageState switchLanguageState) {
    final isEnglish = switchLanguageState.locale.languageCode == 'en';

    return Align(
      alignment: Alignment.centerRight,
      child: SwitchLanguagePills(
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
    );
  }

  // ---------------------------------------------------------------------------
  // Brand
  // ---------------------------------------------------------------------------
  Widget _buildBrand(ThemeData theme, AppLocalizations local) {
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Assets.images.appLogo.image(
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Colors.white,
                  size: 36,
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          local.appTitle,
          style: TextStyle(
            color: theme.colorScheme.primaryContainer,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.8,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Welcome header
  // ---------------------------------------------------------------------------
  Widget _buildWelcomeHeader(ThemeData theme, AppLocalizations local) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          local.signInWelcomeBack,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            letterSpacing: -1.2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          local.signInSignintomanagefinances,
          style: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Login form
  // ---------------------------------------------------------------------------
  Widget _buildLoginForm({
    required ThemeData theme,
    required bool isLoading,
    required AppLocalizations local,
    required SwitchLanguageState switchLanguageState,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InputHelper(
                label: local.signInEmailAddress,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                hintText: local.signInExampleEmailAddress,
                prefixIcon: Icons.mail_outline_rounded,
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty) {
                    return local.signInEnteryouremailaddress;
                  }

                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                    return local.signInEntervalidemailaddress;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 28),

              InputHelper(
                label: local.signInPassword,
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onFieldSubmitted: (_) => isLoading ? null : _signIn(),
                hintText: local.signInEnteryourpassword,
                prefixIcon: Icons.lock_outline_rounded,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return local.signInPleaseenteryourpassword;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.go('/forgot-password'),
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.secondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 8,
                    ),
                  ),
                  child: Text(
                    '${local.signInForgotPassword} ?',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SubmitButton(
                onPressed: isLoading ? null : _signIn,

                isLoading: isLoading,
                children: [
                  Text(
                    local.signIn,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward_rounded, size: 24),
                ],
              ),

              const SizedBox(height: 32),

              _buildDivider(theme, local),

              const SizedBox(height: 28),

              _buildAlternativeSignInButtons(theme, local, switchLanguageState),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Divider
  // ---------------------------------------------------------------------------
  Widget _buildDivider(ThemeData theme, AppLocalizations local) {
    return Row(
      children: [
        Expanded(child: Divider(color: theme.colorScheme.outline)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            local.signInOrcontinuewith,
            style: TextStyle(
              fontSize: 15,
              color: theme.colorScheme.outlineVariant,
            ),
          ),
        ),
        Expanded(child: Divider(color: theme.colorScheme.outline)),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Alternative sign in
  // ---------------------------------------------------------------------------
  Widget _buildAlternativeSignInButtons(
    ThemeData theme,
    AppLocalizations local,
    SwitchLanguageState switchLanguageState,
  ) {
    return Row(
      children: [
        Expanded(
          child: OutlineButton.icon(
            onPressed: () =>
                _showComingSoon(local.signInfaceId, switchLanguageState),
            icon: Icon(
              Icons.fingerprint_rounded,
              color: theme.colorScheme.secondary,
              size: 25,
            ),
            label: Text(local.signInfaceId),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlineButton(
            onPressed: () =>
                _showComingSoon(local.signIngoogle, switchLanguageState),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'G',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4285F4),
                  ),
                ),
                const SizedBox(width: 10),
                Text(local.signIngoogle),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Sign up footer
  // ---------------------------------------------------------------------------
  Widget _buildSignUpFooter(ThemeData theme, AppLocalizations local) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      children: [
        Text(
          '${local.signInDonthaveaccount} ?',
          style: theme.textTheme.bodyLarge,
        ),
        TextButton(
          onPressed: () => context.go('/register'),
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          ),
          child: Text(
            local.signUp,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
