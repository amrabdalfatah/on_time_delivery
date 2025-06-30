


import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';

class FormDivider extends StatelessWidget {
  const FormDivider({
    super.key,
    required this.dividerText,
  });

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Flexible(
          child: Divider(
            thickness: 0.5,
            color: OColors.darkGrey,
            indent: 60,
            endIndent: 5,
          ),
        ),
        Text(
          dividerText,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        const Flexible(
          child: Divider(
            thickness: 0.5,
            color: OColors.darkGrey,
            indent: 5,
            endIndent: 60,
          ),
        ),
      ],
    );
  }
}