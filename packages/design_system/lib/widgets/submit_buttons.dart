import 'package:material_ui/material_ui.dart';

import '../index.dart';

class SubmitButtons extends StatelessWidget {
  final void Function()? onPressed;
  final bool isLoading;
  final List<Widget> children;

  const SubmitButtons({
    super.key,
    required this.onPressed,
    required this.isLoading,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: DuitLogColors.primaryContainer,
          foregroundColor: DuitLogColors.onPrimary,
          disabledBackgroundColor: DuitLogColors.primaryFixedDim,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: DuitLogColors.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: children,
              ),
      ),
    );
  }
}
