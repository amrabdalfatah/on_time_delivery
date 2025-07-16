import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';

class OShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: OColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );

  static final horizontalProductShadow = BoxShadow(
    color: OColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );
}
