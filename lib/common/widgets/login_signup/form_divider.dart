import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class FormDivider extends StatelessWidget {
  const FormDivider({super.key, required this.dividerText});

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            thickness: 0.5,
            color: OColors.darkGrey,
            indent: Dimensions.height64,
            endIndent: Dimensions.width4,
          ),
        ),
        Text(dividerText, style: Theme.of(context).textTheme.labelMedium),
        Flexible(
          child: Divider(
            thickness: 0.5,
            color: OColors.darkGrey,
            indent: Dimensions.width4,
            endIndent: Dimensions.height64,
          ),
        ),
      ],
    );
  }
}
