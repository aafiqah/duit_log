
import 'dart:ui';

import 'package:flutter/material.dart';

import '../index.dart';

class InputHelper extends StatelessWidget {
  final String label;
  final TextEditingController controller;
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

  const InputHelper({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    required this.textInputAction,
    required this.autofillHints,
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

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(
        color: colorScheme.outlineVariant,
      ),
    );

    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(
        color: colorScheme.primary,
        width: 1.5,
      ),
    );

    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(
        color: colorScheme.error,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onTertiaryFixed,
          ),
        ),

        const SizedBox(height: 12),

        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          autocorrect: false,
          readOnly: readOnly,
          onFieldSubmitted: onFieldSubmitted,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: DuitLogColors.onSurface,
          ),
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
            ),
            prefixIcon: Icon(
              prefixIcon,
              color: colorScheme.onTertiaryFixed,
              size: 23,
            ),
            suffixIcon: suffixIcon,
            filled: false,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 20,
            ),
            border: border,
            enabledBorder: border,
            focusedBorder: focusedBorder,
            errorBorder: errorBorder,
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                color: colorScheme.error,
                width: 1.5,
              ),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
