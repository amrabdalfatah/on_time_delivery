import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/features/authentication/controllers/login/login_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: OColors.grey),
            borderRadius: BorderRadius.circular(Dimensions.height100),
          ),
          child: IconButton(
            onPressed: () => controller.googleSignIn(),
            icon: Image(
              width: Dimensions.height30,
              height: Dimensions.height30,
              image: AssetImage(OImages.googleLogo),
            ),
          ),
        ),
        SizedBox(width: Dimensions.height15),
        // Container(
        //   decoration: BoxDecoration(
        //     border: Border.all(color: OColors.grey),
        //     borderRadius: BorderRadius.circular(Dimensions.height100),
        //   ),
        //   child: IconButton(
        //     onPressed: () {},
        //     icon: Image(
        //       width: Dimensions.height30,
        //       height: Dimensions.height30,
        //       image: AssetImage(OImages.facebookLogo),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
