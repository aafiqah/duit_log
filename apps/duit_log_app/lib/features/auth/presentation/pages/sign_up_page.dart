import 'package:design_system/index.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/index.dart';
import '../../index.dart';
import '../cubit/index.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _register(AppLocalizations local) {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${local.signUpPleaseAccept} ${local.signUpTermofService} ${local.and} ${local.signUpPrivacyPolicy}.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    context.read<AuthBloc>().add(
      AuthEvent.signUpRequested(
        fullName: _nameController.text,
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  Widget _buildTermsCheckbox(
    ColorScheme colorScheme,
    AppLocalizations local,
    SwitchLanguageState switchLanguageState,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _acceptedTerms,
          activeColor: colorScheme.primary,
          side: const BorderSide(color: Color(0xFFBDBDC3)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          onChanged: (value) {
            setState(() {
              _acceptedTerms = value ?? false;
            });
          },
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 11),
            child: Wrap(
              children: [
                Text('${local.signUpAgreeTo} ', style: TextStyle(fontSize: 12)),
                _buildPolicyLink(
                  switchLanguageState,
                  local.signUpTermofService,
                  colorScheme,
                  local,
                ),
                Text(' ${local.and} ', style: TextStyle(fontSize: 12)),
                _buildPolicyLink(
                  switchLanguageState,
                  local.signUpPrivacyPolicy,
                  colorScheme,
                  local,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPolicyLink(
    SwitchLanguageState switchLanguageState,
    String title,
    ColorScheme colorScheme,
    AppLocalizations local,
  ) {
    final isEnglish = switchLanguageState.locale.languageCode == 'en';

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isEnglish
                  ? '$title ${local.signUpNotConfiguredYet}.'
                  : '${local.page} $title ${local.signUpNotConfiguredYet}.',
            ),
          ),
        );
      },
      child: Text(
        title,
        style: TextStyle(fontSize: 12, color: colorScheme.primary, fontWeight: FontWeight.w500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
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
              content: Text(
                message == 'Please check your email to confirm your account.'
                    ? '${local.signUpMessage}.'
                    : message == 'Something went wrong. Please try again.'
                    ? '${local.errorMessage}.'
                    : message,
              ),
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
      builder: (context, state) {
        final isLoading = state.operation == AuthOperation.signingUp;

        return BlocBuilder<SwitchLanguageCubit, SwitchLanguageState>(
          builder: (context, switchLanguageState) {
            return Scaffold(
              backgroundColor: colorScheme.surface,
              appBar: AppbarWidgets(
                hasBackButton: true,
                hasNotification: false,
                hasSwitchLanguange: true,
                centerTitle: true,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.circle, color: colorScheme.primary, size: 13),
                    const SizedBox(width: 10),
                    Text(
                      local.appTitleShort,
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              body: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 520),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  local.signUpCreateAccount,
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: -1.2,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Text(local.signUpDesc, style: TextStyle(fontSize: 16)),

                                const SizedBox(height: 20),

                                Container(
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
                                        spacing: 20,
                                        children: [
                                          InputHelpers(
                                            label: local.signUpFullName,
                                            hintText: 'Alex Morgan',
                                            controller: _nameController,
                                            autofillHints: const [AutofillHints.name],
                                            textInputAction: TextInputAction.next,
                                            prefixIcon: Icons.person_outline_rounded,
                                            validator: (value) {
                                              if (value == null || value.trim().isEmpty) {
                                                return '${local.signUpPleaseFullName}.';
                                              }
                                              return null;
                                            },
                                          ),

                                          InputHelpers(
                                            label: local.emailAddress,
                                            hintText: local.exampleEmailAddress,
                                            controller: _emailController,
                                            autofillHints: const [AutofillHints.email],
                                            keyboardType: TextInputType.emailAddress,
                                            textInputAction: TextInputAction.next,
                                            prefixIcon: Icons.mail_outline_rounded,
                                            validator: (value) {
                                              final email = value?.trim() ?? '';

                                              if (email.isEmpty) {
                                                return '${local.enteryouremailaddress}.';
                                              }

                                              if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                                  .hasMatch(email)) {
                                                return '${local.entervalidemailaddress}.';
                                              }

                                              return null;
                                            },
                                          ),

                                          InputHelpers(
                                            label: local.password,
                                            hintText: local.signUpCreatestrongpassword,
                                            controller: _passwordController,
                                            focusNode: _passwordFocusNode,
                                            onFieldSubmitted: (_) {
                                              _confirmPasswordFocusNode.requestFocus();
                                            },
                                            obscureText: !_isPasswordVisible,
                                            textInputAction: TextInputAction.next,
                                            prefixIcon: Icons.lock_outline_rounded,
                                            autofillHints: const [AutofillHints.password],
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
                                                color: const Color(0xFF77777D),
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return '${local.signUpPleaseenterapassword}.';
                                              }

                                              if (value.length < 8) {
                                                return '${local.signUpPasswordatleastcharacters}.';
                                              }

                                              return null;
                                            },
                                          ),

                                          InputHelpers(
                                            label: local.signUpConfirmPassword,
                                            hintText: local.signUpReenterpassword,
                                            controller: _confirmPasswordController,
                                            focusNode: _confirmPasswordFocusNode,
                                            obscureText: !_isConfirmPasswordVisible,
                                            prefixIcon: Icons.lock_outline_rounded,
                                            textInputAction: TextInputAction.done,
                                            autofillHints: const [AutofillHints.password],
                                            suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  _isConfirmPasswordVisible =
                                                      !_isConfirmPasswordVisible;
                                                });
                                              },
                                              icon: Icon(
                                                _isConfirmPasswordVisible
                                                    ? Icons.visibility_outlined
                                                    : Icons.visibility_off_outlined,
                                                color: const Color(0xFF77777D),
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return '${local.signUpConfirmyourpassword}.';
                                              }

                                              if (value != _passwordController.text) {
                                                return '${local.signUpPasswordsdonotmatch}.';
                                              }

                                              return null;
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),

                                _buildTermsCheckbox(colorScheme, local, switchLanguageState),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              bottomNavigationBar: SafeArea(
                top: false,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withValues(alpha: .97),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withValues(alpha: .08),
                        blurRadius: 14,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: SubmitButtons(
                    onPressed: isLoading ? null : () => _register(local),
                    isLoading: isLoading,
                    children: [
                      Text(
                        local.signUpCreateAccount,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ],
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
