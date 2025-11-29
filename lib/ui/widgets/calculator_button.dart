import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final int flex;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.flex = 1,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? const Color(0xFF333333),
            foregroundColor: textColor ?? Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.symmetric(vertical: 20),
            textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
          child: Text(text),
        ),
      ),
    );
  }
}
