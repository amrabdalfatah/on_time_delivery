import 'package:flutter/material.dart';
import 'package:on_time_delivery/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: ODeviceUtils.getAppBarHeight(),
      right: Dimensions.height20,
      child: TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: Text(OTexts.skip),
      ),
    );
  }
}
