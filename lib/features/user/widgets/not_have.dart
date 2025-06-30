import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';

class NotHave extends StatelessWidget {
  const NotHave({
    super.key,
    required this.text,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          FontAwesomeIcons.fileExport,
          size: Dimensions.height100,
          color: AppColors.mainColor,
        ),
        Padding(
          padding: EdgeInsets.all(Dimensions.height30),
          child: HeadingText(
            text: 'You don\'t have any $text orders at this time.',
            size: Dimensions.font14,
            color: AppColors.mainColor,
          ),
        )
      ],
    );
  }
}
