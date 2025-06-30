import 'package:flutter/material.dart';

import '../utils/colors.dart';

class MainButton extends StatelessWidget {
  final VoidCallback pressed;
  final String text;
  const MainButton({
    super.key,
    required this.pressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: pressed,
      style: const ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          AppColors.secondaryColor,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }
}
