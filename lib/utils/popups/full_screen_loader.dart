import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import '../../common/widgets/loaders/animation_loader.dart';
import '../constants/colors.dart';
import '../helpers/helper_functions.dart';

class FullScreenLoader {
  /// Open a full-screen loading dialog with a given text and animation.
  /// this method doesnot return anything
  ///
  /// Parameters:
  /// - [text]: The text to display in the loading dialog.
  /// - [animation]: The animation widget to display in the loading dialog.
  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: OHelperFunctions.isDarkMode(Get.context!)
              ? OColors.dark
              : OColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              SizedBox(height: Dimensions.height100 * 2.5),
              AnimationLoaderWidget(text: text, animation: animation),
            ],
          ),
        ),
      ),
    );
  }

  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
