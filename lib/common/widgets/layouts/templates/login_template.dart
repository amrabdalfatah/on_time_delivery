import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class LoginTemplate extends StatelessWidget {
  const LoginTemplate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: Dimensions.width100 * 2.5,
        child: SingleChildScrollView(
          child: Container(
            padding: OSpacingStyle.paddingWithAppbarHeight,
            decoration: BoxDecoration(
              color: OColors.white,
              borderRadius: BorderRadius.circular(Dimensions.height20),
              border: Border.all(color: OColors.black),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
