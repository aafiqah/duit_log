import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../index.dart';

class InputHelpers extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;
  final bool readOnly;
  final Function(String)? onFieldSubmitted;
  final String hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;

  const InputHelpers({
    super.key,
    required this.label,
    required this.controller,
    this.focusNode,
    this.obscureText = false,
    this.keyboardType,
    required this.textInputAction,
    this.autofillHints,
    this.readOnly = false,
    this.onFieldSubmitted,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onTertiaryFixed,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 12),

        TextFormField(
          controller: controller,
          focusNode: focusNode,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          autocorrect: false,
          readOnly: readOnly,
          onFieldSubmitted: onFieldSubmitted,
          style: theme.textTheme.bodyLarge?.copyWith(color: DuitLogColors.onSurface),
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          showCursor: !readOnly,
          enableInteractiveSelection: !readOnly,
          selectAllOnFocus: !readOnly,
          selectionWidthStyle: BoxWidthStyle.tight,
          selectionHeightStyle: BoxHeightStyle.tight,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onTertiaryFixed,
              fontSize: 14,
            ),
            prefixIcon: Icon(prefixIcon, color: colorScheme.onTertiaryFixed, size: 23),
            suffixIcon: suffixIcon,
            filled: false,
            contentPadding: const EdgeInsets.all(15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: colorScheme.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: colorScheme.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: colorScheme.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: colorScheme.error, width: 1.5),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
