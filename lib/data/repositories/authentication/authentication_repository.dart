import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:on_time_delivery/data/repositories/user/user_repository.dart';
import 'package:on_time_delivery/features/authentication/screens/login/login.dart';
import 'package:on_time_delivery/features/authentication/screens/onboarding/onboarding.dart';
import 'package:on_time_delivery/features/authentication/screens/signup/verify_email.dart';
import 'package:on_time_delivery/navigation_menu.dart';
import 'package:on_time_delivery/routes/routes.dart';
import 'package:on_time_delivery/utils/constants/enums.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';
import 'package:on_time_delivery/utils/local_storage/storage_utility.dart';
import '../../../utils/exceptions/firebase_auth_exceptions.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  /// Get Authentication User Data
  User? get authUser => _auth.currentUser;

  /// Get IsAuthenticated User
  bool get isAuthenticated => _auth.currentUser != null;

  /// Called from main.dart on app start
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    _auth.setPersistence(Persistence.LOCAL);
    // if (Platform.isAndroid || Platform.isIOS) {
    //   FlutterNativeSplash.remove();
    // } else {
    //   _auth.setPersistence(Persistence.LOCAL);
    //   // screenRedirect();
    // }
  }

  /// Function to show Relevant Screen
  screenRedirect(AppRole role) async {
    // localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
    // localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
    final user = _auth.currentUser;
    if (user != null) {
      if (role == AppRole.admin) {
        Get.offAllNamed(ORoutes.dashboard);
      } else {
        if (user.emailVerified) {
          // initialize user specific storage
          await OLocalStorage.init(user.uid);
          Get.offAll(() => const NavigationMenu());
        } else {
          Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
        }
      }
    } else {
      if (role == AppRole.admin) {
        Get.offAllNamed(ORoutes.login);
      } else {
        // Local Storage
        deviceStorage.writeIfNull('IsFirstTime', true);
        deviceStorage.read('IsFirstTime') != true
            ? Get.offAllNamed(ORoutes.login)
            : Get.offAllNamed(ORoutes.onBoarding);
      }
    }
  }

  /* ----------------------- Email & Password Sign-in ----------------------- */
  /// [EmailAuthentication] - SignIn
  Future<UserCredential> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /// [EmailAuthentication] - Register
  Future<UserCredential> registerWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /// [EmailAuthentication] - ReAuthenticate User
  Future<void> reAuthenticateWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await _auth.currentUser!.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /// [EmailAuthentication] - Mail Verification
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /// [EmailAuthentication] - Forget Password
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /* ----------------------- Social Sign-in ----------------------- */
  /// [GoogleAuthentication] - Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth =
          await userAccount?.authentication;

      // Create a new credential
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      // Once signed in, return the UserCredential
      return await _auth.signInWithCredential(credentials);
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      if (kDebugMode) print('Error in signInWithGoogle: $e');
      return null;
    }
  }

  /// [FacebookAuthentication] - Facebook

  /* ----------------------- Logout ----------------------- */
  /// [LogoutUser] - Valid for any authentication
  Future<void> logout() async {
    try {
      // await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      Get.offAllNamed(ORoutes.login);
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  /// [DeleteUser] - Remove User Auth and Firestore Account.
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance.removeUserRecord(_auth.currentUser!.uid);
      await _auth.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      throw OFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }
}
