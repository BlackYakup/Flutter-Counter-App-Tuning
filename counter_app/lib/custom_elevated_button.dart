import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? bgColor;
  final Color? fgColor;
  final String label;

  CustomElevatedButton({required this.onPressed, this.bgColor, this.fgColor, this.label = "leer"});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: fgColor,
        ),
        onPressed: onPressed, 
        child: Text(label)
      ),
    );
  }
}
