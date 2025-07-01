import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/user/user_repository.dart';
import 'package:on_time_delivery/features/personalization/models/user_model.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final userRepository = Get.put(UserRepository());

  /// Save user Record from any registeration provider
  Future<void> saveUserRecord(UserCredential? userCredential) async {
    try {
      if (userCredential != null) {
        // Convert Name to first and last name
        final nameParts = UserModel.nameParts(
          userCredential.user!.displayName ?? '',
        );
        final username = UserModel.generateUsername(
          userCredential.user!.displayName ?? '',
        );

        // Map data to UserModel
        final newUser = UserModel(
          id: userCredential.user!.uid,
          firstName: nameParts[0],
          lastName: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          username: username,
          email: userCredential.user!.email ?? '',
          phoneNumber: userCredential.user!.phoneNumber ?? '',
          profilePicture: userCredential.user!.photoURL ?? '',
        );

        // Save user data 
        await userRepository.saveUserRecord(newUser);
      }
    } catch (e) {
      OLoaders.warningSnackBar(
        title: 'Data not saved',
        message:
            'Something went wrong while saving your information. Please try again later.',
      );
    }
  }
}
