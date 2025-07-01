import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/features/personalization/controllers/user_controller.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/helpers/network_manager.dart';
import 'package:on_time_delivery/utils/popups/full_screen_loader.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  /// Variables
  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  @override
  void onInit() {
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
    rememberMe.value =
        localStorage.read('REMEMBER_ME_EMAIL') != null &&
        localStorage.read('REMEMBER_ME_PASSWORD') != null;
    super.onInit();
  }

  ///  --- Login
  void emailAndPasswordSignIn() async {
    try {
      /// start loading
      FullScreenLoader.openLoadingDialog('Logging you in...', OImages.appLogo);

      /// check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // remove loader
        FullScreenLoader.stopLoading();
        return;
      }

      /// form validation
      if (!loginFormKey.currentState!.validate()) {
        // remove loader
        FullScreenLoader.stopLoading();
        return;
      }

      /// Save data to local storage
      if (rememberMe.value) {
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      /// login user in the firebase auth
      await AuthenticationRepository.instance.loginWithEmailAndPassword(
        email.text.trim(),
        password.text.trim(),
      );

      // final userRepository = Get.put(UserRepository());
      // await userRepository.saveUserRecord(newUser);

      // remove loader
      FullScreenLoader.stopLoading();
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // remove loader
      FullScreenLoader.stopLoading();

      // show some generic error to the user
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// --- Google Sign-in
  Future<void> googleSignIn() async {
    try {
      /// start loading
      FullScreenLoader.openLoadingDialog('Logging you in...', OImages.appLogo);

      /// check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // remove loader
        FullScreenLoader.stopLoading();
        return;
      }

      /// Google Authentication
      final userCred = await AuthenticationRepository.instance
          .signInWithGoogle();

      /// Save user record
      await userController.saveUserRecord(userCred);

      // remove loader
      FullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // remove loader
      FullScreenLoader.stopLoading();
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
