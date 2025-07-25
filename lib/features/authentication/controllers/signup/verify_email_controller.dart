import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/success_screen/success_screen.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/utils/constants/enums.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  /// Variables
  /// Send Email whenever verify screen appears & set timer for auto redirect
  @override
  void onInit() {
    sendEmailVerification();
    setTimerForAutoRedirect();
    super.onInit();
  }

  /// Send Email Verification link
  sendEmailVerification() async {
    try {
      await AuthenticationRepository.instance.sendEmailVerification();
      OLoaders.successSnackBar(
        title: 'Email Sent',
        message:
            'Please check your email for verification link. You can get link for spam on your Gmail',
      );
    } catch (e) {
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Timer to automatically redirect on Email Verification
  setTimerForAutoRedirect() {
    Timer.periodic(const Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        // Stop the timer
        timer.cancel();
        // Show success message
        OLoaders.successSnackBar(
          title: 'Email Verified',
          message: 'Your email has been successfully verified.',
        );
        // Redirect to home or next screen
        Get.off(
          () => SuccessScreen(
            image: OImages.appLogoPng,
            title: OTexts.yourAccountCreatedTitle,
            subTitle: OTexts.yourAccountCreatedSubTitle,
            onPressed: () =>
                AuthenticationRepository.instance.screenRedirect(AppRole.user),
          ),
        ); // Adjust the route as needed
      }
    });
  }

  /// Manually Check Email Verification
  checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      Get.off(
        () => SuccessScreen(
          image: OImages.appLogoPng,
          title: OTexts.yourAccountCreatedTitle,
          subTitle: OTexts.yourAccountCreatedSubTitle,
          onPressed: () =>
              AuthenticationRepository.instance.screenRedirect(AppRole.user),
        ),
      ); // Adjust the route as needed
    }
  }
}
