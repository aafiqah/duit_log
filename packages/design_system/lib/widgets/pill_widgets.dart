import 'package:material_ui/material_ui.dart';

class PillWidgets extends StatelessWidget {
  const PillWidgets({
    super.key,
    required this.text,
    required this.background,
    required this.foreground,
    this.small = false,
  });
  final String text;
  final Color background, foreground;
  final bool small;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: small ? 8 : 10, vertical: small ? 3 : 5),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(999)),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelSmall
          ?.copyWith(color: foreground, fontWeight: FontWeight.w700, fontSize: small ? 10 : null),
    ),
  );
}
