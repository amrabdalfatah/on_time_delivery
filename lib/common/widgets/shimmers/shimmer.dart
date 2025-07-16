import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:shimmer/shimmer.dart';

import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({
    super.key,
    required this.width,
    required this.height,
    this.radius,
    this.color,
  });

  final double? width, height, radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return Shimmer.fromColors(
      baseColor: dark ? Colors.grey[850]! : Colors.grey[300]!,
      highlightColor: dark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? (dark ? OColors.darkerGrey : OColors.white),
          borderRadius: BorderRadius.circular(radius ?? Dimensions.height15),
        ),
      ),
    );
  }
}
