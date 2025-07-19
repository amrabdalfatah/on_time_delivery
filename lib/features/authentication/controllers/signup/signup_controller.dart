import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/data/repositories/user/user_repository.dart';
import 'package:on_time_delivery/features/authentication/screens/signup/verify_email.dart';
import 'package:on_time_delivery/features/personalization/models/user_model.dart';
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
  void signup() async {
    try {
      // start loading
      FullScreenLoader.openLoadingDialog(
        'We are processing your information....',
        OImages.appLogo,
      );
      // check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // remove loader
        FullScreenLoader.stopLoading();
        return;
      }
      // form validation
      if (!signupFormKey.currentState!.validate()) {
        // remove loader
        FullScreenLoader.stopLoading();
        return;
      }
      // privacy policy
      if (!privacyPolicy.value) {
        FullScreenLoader.stopLoading();
        OLoaders.warningSnackBar(
          title: 'Accept Privacy Policy',
          message:
              'In order to create an account, you must have to read and accept the Privacy Policy & Terms of Use.',
        );
        return;
      }
      // register user in the firebase auth and save user data in firebase
      final userCred = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
            email.text.trim(),
            password.text.trim(),
          );
      // save authenticated user data in the firebase firestore
      final newUser = UserModel(
        id: userCred.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: userName.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      // remove loader
      FullScreenLoader.stopLoading();

      // show success message
      OLoaders.successSnackBar(
        title: 'Congratulations',
        message: 'Your account has been created! Verify email to continue.',
      );

      // move to verify email screen
      Get.to(() => VerifyEmailScreen(email: email.text.trim()));
    } catch (e) {
      // remove loader
      FullScreenLoader.stopLoading();

      // show some generic error to the user
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
