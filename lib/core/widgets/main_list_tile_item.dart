import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/dimensions.dart';
import '../widgets/heading_text.dart';

class MainListTileItem extends StatelessWidget {
  const MainListTileItem({
    super.key,
    required this.onPress,
    required this.icon,
    required this.text,
  });

  final VoidCallback onPress;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      leading: Container(
        height: Dimensions.height40,
        width: Dimensions.height40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            Dimensions.radius15,
          ),
          color: Colors.white,
        ),
        child: Center(
          child: Icon(
            icon,
            size: Dimensions.iconSize24,
            color: AppColors.secondaryColor,
          ),
        ),
      ),
      title: HeadingText(
        text: text,
        size: Dimensions.font20,
        color: Colors.white,
      ),
    );
  }
}
