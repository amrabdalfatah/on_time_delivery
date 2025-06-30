import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';

class ActionIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const ActionIcon({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: Dimensions.width10,
      ),
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: Dimensions.height40,
          width: Dimensions.height40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              Dimensions.radius15,
            ),
            color: Colors.white,
          ),
          child: Icon(
            icon,
            color: AppColors.secondaryColor,
          ),
        ),
      ),
    );
  }
}
