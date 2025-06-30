import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  final String text;
  final Color color;
  final double size;

  const HeadingText({
    super.key,
    required this.text,
    this.color = Colors.black,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}
