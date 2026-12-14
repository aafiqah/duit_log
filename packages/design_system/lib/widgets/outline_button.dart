
import 'package:flutter/material.dart';

class OutlineButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool expand;

  const OutlineButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = 58,
    this.borderRadius = 18,
    this.padding,
    this.expand = false,
  }) : icon = null;

  const OutlineButton.icon({
    super.key,
    required this.onPressed,
    required Widget this.icon,
    required Widget label,
    this.height = 58,
    this.borderRadius = 18,
    this.padding,
    this.expand = false,
  })  : child = label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final button = OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF19191F),
        side: const BorderSide(color: Color(0xFFD0D0D0)),
        minimumSize: const Size(0, 58),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      child: icon != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                icon!,
                const SizedBox(width: 8),
                child,
              ],
            )
          : child,
    );

    if (expand) {
      return Expanded(child: button);
    }

    return button;
  }
}
