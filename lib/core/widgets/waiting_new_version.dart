import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/dimensions.dart';
import '../widgets/heading_text.dart';

class WaitingNewVersion extends StatelessWidget {
  const WaitingNewVersion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.published_with_changes_outlined,
          size: Dimensions.height100,
          color: AppColors.mainColor,
        ),
        Padding(
          padding: EdgeInsets.all(Dimensions.height30),
          child: HeadingText(
            text: 'still working on it, \nwaiting for new version',
            size: Dimensions.font16,
            color: AppColors.mainColor,
          ),
        )
      ],
    );
  }
}
