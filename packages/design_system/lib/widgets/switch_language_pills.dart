
import 'package:flutter/material.dart';

import '../index.dart';

class SwitchLanguagePills extends StatelessWidget {
  final void Function(int) onPressed;
  final List<bool> isSelected;
  final List<Widget> children;

  const SwitchLanguagePills({
    super.key,
    required this.onPressed,
    required this.isSelected,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: DuitLogColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(9999),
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
      child: ToggleButtons(
        isSelected: isSelected,
        onPressed: onPressed,
        constraints: const BoxConstraints(
          minHeight: 24,
          minWidth: 40,
        ),
        borderRadius: BorderRadius.circular(9999),
        borderWidth: 0,
        selectedBorderColor: Colors.transparent,
        fillColor: DuitLogColors.primaryContainer,
        color: DuitLogColors.onSurfaceVariant,
        selectedColor: DuitLogColors.onSurface,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        children: children,
      ),
    );
  }
}
