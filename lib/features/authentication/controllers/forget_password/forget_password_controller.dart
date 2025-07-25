import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/features/authentication/screens/password_conf/reset_password.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/helpers/network_manager.dart';
import 'package:on_time_delivery/utils/popups/full_screen_loader.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  /// Variables
  final emailForget = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();

  /// Send Reset Password Email
  void sendPasswordResetEmail() async {
    print('//////////////////////////');
    print('Sending Password Reset Email');
    print('//////////////////////////');

    try {
      // Start Loading
      // FullScreenLoader.openLoadingDialog(
      //   'Processing your request....',
      //   OImages.appLogoPng,
      // );

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }
      print('validate before');

      // Form Validation
      if (!forgetPasswordFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      print('validate not working');

      await AuthenticationRepository.instance.sendPasswordResetEmail(
        emailForget.text.trim(),
      );

      // remove loader
      FullScreenLoader.stopLoading();

      // Show success screen
      OLoaders.successSnackBar(
        title: 'Email sent',
        message: 'Email Link sent to reset your password',
      );

      // Redirect
      Get.to(() => ResetPasswordScreen(email: emailForget.text.trim()));
    } catch (e) {
      FullScreenLoader.stopLoading();
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  resendPasswordResetEmail(String email) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        'Processing your request....',
        OImages.appLogoPng,
      );

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendPasswordResetEmail(email);

      // remove loader
      FullScreenLoader.stopLoading();

      // Show success screen
      OLoaders.successSnackBar(
        title: 'Email sent',
        message: 'Email Link sent to reset your password',
      );
    } catch (e) {
      FullScreenLoader.stopLoading();
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
