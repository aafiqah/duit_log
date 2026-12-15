import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../index.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _acceptedTerms = false;

  static const _primaryColor = Color(0xFF7C3AED);
  static const _navyColor = Color(0xFF172554);
  static const _backgroundColor = Color(0xFFFAF8FC);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Terms of Service and Privacy Policy.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    context.read<AuthBloc>().add(
      AuthEvent.signUpRequested(
        fullName: _nameController.text,
        email: _emailController.text.trim(),
        phoneNumber: _phoneController.text,
        password: _passwordController.text,
      ),
    );
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Please enter your email address.';
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password.';
    }

    if (value.length < 8) {
      return 'Password must contain at least 8 characters.';
    }

    return null;
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF999999),
        fontSize: 15,
      ),
      prefixIcon: Icon(
        prefixIcon,
        color: const Color(0xFF77777D),
        size: 23,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 19,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFD0D0D0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFD0D0D0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: _primaryColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Color(0xFFDC2626),
          width: 1.5,
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
    Iterable<String>? autofillHints,
    String? Function(String?)? validator,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF19191F),
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          obscureText: obscureText,
          autocorrect: false,
          decoration: _inputDecoration(
            hintText: hint,
            prefixIcon: icon,
            suffixIcon: suffixIcon,
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildPasswordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required bool isVisible,
    required VoidCallback onVisibilityChanged,
    String? Function(String?)? validator,
    TextInputAction textInputAction = TextInputAction.next,
  }) {
    return _buildField(
      label: label,
      hint: hint,
      icon: Icons.lock_outline_rounded,
      controller: controller,
      obscureText: !isVisible,
      textInputAction: textInputAction,
      validator: validator,
      suffixIcon: IconButton(
        onPressed: onVisibilityChanged,
        icon: Icon(
          isVisible
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          color: const Color(0xFF77777D),
        ),
      ),
    );
  }

  Widget _buildBrand() {
    return Row(
      children: [
        IconButton(
          onPressed: () => context.go('/login'),
          icon: const Icon(
            Icons.arrow_back_rounded,
            size: 30,
            color: Color(0xFF19191F),
          ),
        ),
        const Spacer(),
        const Icon(
          Icons.circle,
          color: _primaryColor,
          size: 13,
        ),
        const SizedBox(width: 10),
        const Text(
          'Duit Log',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w500,
            color: Color(0xFF55555B),
          ),
        ),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _acceptedTerms,
          activeColor: _primaryColor,
          side: const BorderSide(color: Color(0xFFBDBDC3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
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
                const Text(
                  'I agree to the ',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF55555B),
                  ),
                ),
                _buildPolicyLink('Terms of Service'),
                const Text(
                  ' and ',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF55555B),
                  ),
                ),
                _buildPolicyLink('Privacy Policy'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPolicyLink(String title) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title page is not configured yet.'),
          ),
        );
      },
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          color: _primaryColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCreateAccountButton(bool isLoading) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: isLoading ? null : _register,
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _primaryColor.withValues(alpha: 0.6),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : const Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildFooter() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const Text(
          'Already have an account?',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF55555B),
          ),
        ),
        TextButton(
          onPressed: () => context.go('/login'),
          style: TextButton.styleFrom(
            foregroundColor: _primaryColor,
          ),
          child: const Text(
            'Sign In',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
        final isLoading = state.operation == AuthOperation.signingUp;

        return Scaffold(
          backgroundColor: _backgroundColor,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 32,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildBrand(),

                            const SizedBox(height: 44),

                            const Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -1.2,
                                color: _navyColor,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Start managing your bills and expenses smarter',
                              style: TextStyle(
                                fontSize: 17,
                                color: Color(0xFF55555B),
                              ),
                            ),

                            const SizedBox(height: 44),

                            Form(
                              key: _formKey,
                              child: AutofillGroup(
                                child: Column(
                                  children: [
                                    _buildField(
                                      label: 'Full Name',
                                      hint: 'Alex Morgan',
                                      icon: Icons.person_outline_rounded,
                                      controller: _nameController,
                                      autofillHints: const [
                                        AutofillHints.name,
                                      ],
                                      validator: (value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
                                          return 'Please enter your full name.';
                                        }
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 26),

                                    _buildField(
                                      label: 'Email Address',
                                      hint: 'alex.morgan@example.com',
                                      icon: Icons.mail_outline_rounded,
                                      controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      autofillHints: const [
                                        AutofillHints.email,
                                      ],
                                      validator: _validateEmail,
                                    ),

                                    const SizedBox(height: 26),

                                    _buildField(
                                      label: 'Phone Number',
                                      hint: '+60 12-345 6789',
                                      icon: Icons.phone_outlined,
                                      controller: _phoneController,
                                      keyboardType: TextInputType.phone,
                                      autofillHints: const [
                                        AutofillHints.telephoneNumber,
                                      ],
                                      validator: (value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
                                          return 'Please enter your phone number.';
                                        }
                                        if (value.trim().length < 8) {
                                          return 'Please enter a valid phone number.';
                                        }
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 26),

                                    _buildPasswordField(
                                      label: 'Password',
                                      hint: 'Create a strong password',
                                      controller: _passwordController,
                                      isVisible: _isPasswordVisible,
                                      onVisibilityChanged: () {
                                        setState(() {
                                          _isPasswordVisible =
                                              !_isPasswordVisible;
                                        });
                                      },
                                      validator: _validatePassword,
                                    ),

                                    const SizedBox(height: 26),

                                    _buildPasswordField(
                                      label: 'Confirm Password',
                                      hint: 'Re-enter your password',
                                      controller: _confirmPasswordController,
                                      isVisible: _isConfirmPasswordVisible,
                                      onVisibilityChanged: () {
                                        setState(() {
                                          _isConfirmPasswordVisible =
                                              !_isConfirmPasswordVisible;
                                        });
                                      },
                                      textInputAction: TextInputAction.done,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Please confirm your password.';
                                        }

                                        if (value !=
                                            _passwordController.text) {
                                          return 'Passwords do not match.';
                                        }

                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 20),

                                    _buildTermsCheckbox(),

                                    const SizedBox(height: 28),

                                    _buildCreateAccountButton(isLoading),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 56),

                            Center(child: _buildFooter()),

                            const SizedBox(height: 16),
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
}
