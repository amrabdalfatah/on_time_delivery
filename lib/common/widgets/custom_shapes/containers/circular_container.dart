import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class CircularContainer extends StatelessWidget {
  const CircularContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.radius,
    this.margin,
    this.padding = 0,
    this.backgroundColor = OColors.white,
  });

  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsets? margin;
  final double padding;
  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? Dimensions.height100 * 4,
      height: height ?? Dimensions.height100 * 4,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius ?? Dimensions.height100 * 4),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
