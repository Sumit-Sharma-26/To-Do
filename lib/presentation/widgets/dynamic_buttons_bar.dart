import 'package:flutter/material.dart';
import 'package:todo_task/domain/models/dynamic_button_config.dart';

class DynamicButtonsBar extends StatelessWidget {
  final List<DynamicButtonConfig> buttons;
  final ValueChanged<String> onAction;

  const DynamicButtonsBar({
    super.key,
    required this.buttons,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: buttons.map((b) {
        return OutlinedButton(
          onPressed: () => onAction(b.action),
          child: Text(b.label),
        );
      }).toList(),
    );
  }
}