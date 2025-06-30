import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/helpers/network_manager.dart';
import 'package:on_time_delivery/utils/popups/full_screen_loader.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final hidePassword = true.obs;
  final privacyPolicy = false.obs;
  final email = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  ///  --- SignUp
  Future<void> signup() async {
    try {
      // start loading
      FullScreenLoader.openLoadingDialog(
        'We are processing your information....',
        OImages.appLogo,
      );
      // check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        return;
      }
      // form validation
      if (!signupFormKey.currentState!.validate()) {
        return;
      }
      // privacy policy
      if (!privacyPolicy.value) {
        OLoaders.warningSnackBar(
          title: 'Accept Privacy Policy',
          message:
              'In order to create an account, you must have to read and accept the Privacy Policy & Terms of Use.',
        );
        return;
      }
      // register user in the firebase auth and save user data in firebase
      // save authenticated user data in the firebase firestore
      // show success message
      // move to verify email screen
    } catch (e) {
      // show some generic error to the user
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      // remove loader
      FullScreenLoader.stopLoading();
    }
  }
}
