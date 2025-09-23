import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final VoidCallback? onPress;
  final Color color;
  final Color? pressedColor;
  final String label;

  const Button({
    super.key,
    this.onPress,
    required this.color,
    this.pressedColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.fromMap({
          WidgetState.pressed | WidgetState.hovered: pressedColor,
          WidgetState.any: color,
        }),
        foregroundColor: WidgetStateProperty.all(Colors.white),
      ),
      onPressed: onPress,
      child: Text(label, style: TextStyle(fontSize: 20.0)),
    );
  }
}
