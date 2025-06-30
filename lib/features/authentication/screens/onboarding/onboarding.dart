import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import '../../controllers/onboarding/onboarding_controller.dart';
import 'widgets/onboarding_next_button.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/onboarding_skip.dart';
import 'widgets/onboarding_dot_navigation.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          // Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: OImages.onBoarding1,
                title: OTexts.onBoardingTitle1,
                subTitle: OTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: OImages.onBoarding1,
                title: OTexts.onBoardingTitle2,
                subTitle: OTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: OImages.onBoarding1,
                title: OTexts.onBoardingTitle3,
                subTitle: OTexts.onBoardingSubTitle3,
              ),
            ],
          ),
          // Skip Button
          const OnBoardingSkip(),

          // Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),

          // Circular Button
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
