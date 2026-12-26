import 'package:design_system/index.dart';
import 'package:duit_log_app/features/auth/presentation/cubit/index.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../l10n/index.dart';
import '../index.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    context.read<AuthBloc>().add(AuthEvent.passwordResetRequested(email: _emailController.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final local = AppLocalizations.of(context)!;

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage || previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;

        if (message == null || message.isEmpty) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                message == 'If an account exists for that email, we`ll send a password reset link.'
                    ? '${local.forgotPasswordMessage}.'
                    : message == 'Something went wrong. Please try again.'
                    ? '${local.errorMessage}.'
                    : message,
              ),
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
      builder: (context, state) {
        return BlocBuilder<SwitchLanguageCubit, SwitchLanguageState>(
          builder: (context, switchLanguageState) {
            final isEnglish = switchLanguageState.locale.languageCode == 'en';
            return Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  padding: const EdgeInsets.only(left: 10),
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded, size: 30),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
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
                  ),
                ],
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon
                        Row(
                          spacing: 10,
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Icon(Icons.lock_reset_rounded, size: 32, color: colorScheme.surface),
                            ),

                            Text(
                              '${local.forgotPassword}?',
                              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Text(
                          '${local.forgotPasswordDesc}.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.6),
                        ),

                        const SizedBox(height: 36),

                        Text(
                          local.emailAddress,
                          style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                        ),

                        const SizedBox(height: 10),

                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.email],
                          onFieldSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: local.forgotPasswordEnteremailaddress,
                            prefixIcon: const Icon(Icons.email_outlined),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return '${local.enteryouremailaddress}.';
                            }

                            final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                            if (!emailRegex.hasMatch(value.trim())) {
                              return '${local.entervalidemailaddress}.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 28),

                        SubmitButton(
                          onPressed: state.operation == AuthOperation.resettingPassword ? null : _submit,

                          isLoading: state.operation == AuthOperation.resettingPassword,
                          children: [
                            Text(local.forgotPasswordSendrResetLink, style: TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
