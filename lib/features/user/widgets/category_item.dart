import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const CategoryItem({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: Dimensions.width70,
      child: Padding(
        padding: EdgeInsets.only(right: Dimensions.width10),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.secondaryColor,
                  borderRadius: BorderRadius.circular(
                    Dimensions.radius20,
                  ),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: Dimensions.width20,
                ),
              ),
            ),
            Text(
              text,
              style: TextStyle(
                fontSize: Dimensions.font14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
