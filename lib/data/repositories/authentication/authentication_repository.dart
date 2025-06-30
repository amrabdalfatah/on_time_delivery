import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:on_time_delivery/features/authentication/screens/login/login.dart';
import 'package:on_time_delivery/features/authentication/screens/onboarding/onboarding.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find(); 

  /// Variables
  final deviceStorage = GetStorage();

  /// Called from main.dart on app start
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  /// Function to show Relevant Screen
  screenRedirect() async {
    // Local Storage
    deviceStorage.writeIfNull('IsFirstTime', true);
    deviceStorage.read('IsFirstTime') != true
        ? Get.offAll(() => const LoginScreen())
        : Get.offAll(() => const OnBoardingScreen());
  }

  /* ----------------------- Email & Password Sign-in ----------------------- */
  /// [EmailAuthentication] - SignIn
  /// [EmailAuthentication] - Register
  /// [EmailAuthentication] - ReAuthenticate User
  /// [EmailAuthentication] - Mail Verification
  /// [EmailAuthentication] - Forget Password

  /* ----------------------- Social Sign-in ----------------------- */
  /// [GoogleAuthentication] - Google
  /// [FacebookAuthentication] - Facebook

  /* ----------------------- Logout ----------------------- */
  /// [LogoutUser] - Valid for any authentication
  /// [DeleteUser] - Remove User Auth and Firestore Account.
}
