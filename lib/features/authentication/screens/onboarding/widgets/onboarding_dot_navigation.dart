import 'package:flutter/material.dart';
import 'package:on_time_delivery/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final dark = OHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: ODeviceUtils.getBottomNavigationBarHeight() + 25,
      left: Dimensions.height20,
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? OColors.white : OColors.black,
          dotHeight: 6,
        ),
      ),
    );
  }
}
