import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/dimensions.dart';

class ClickText extends StatelessWidget {
  final VoidCallback onPress;
  final String text;
  const ClickText({
    super.key,
    required this.onPress,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPress,
      child: Text(
        text,
        style: TextStyle(
          fontSize: Dimensions.font12,
          color: AppColors.mainColor,
        ),
      ),
    );
  }
}
