import 'package:material_ui/material_ui.dart';

class DividerWidget extends StatelessWidget {
  final ThemeData theme;
  final bool hasTitle;
  final String? title;

  const DividerWidget({
    super.key,
    required this.theme,
    required this.hasTitle,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return hasTitle == true
        ? Row(
            children: [
              Expanded(child: Divider(color: theme.colorScheme.outline)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  title ?? '',
                  style: TextStyle(
                    fontSize: 15,
                    color: theme.colorScheme.outlineVariant,
                  ),
                ),
              ),
              Expanded(child: Divider(color: theme.colorScheme.outline)),
            ],
          )
        : Expanded(child: Divider(color: theme.colorScheme.outline));
  }
}
