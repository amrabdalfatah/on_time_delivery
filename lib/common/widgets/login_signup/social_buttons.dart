import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/features/authentication/controllers/login/login_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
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
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () => controller.googleSignIn(),
            icon: const Image(
              width: OSizes.iconMd,
              height: OSizes.iconMd,
              image: AssetImage(OImages.googleLogo),
            ),
          ),
        ),
        const SizedBox(width: OSizes.spaceBtwItems),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: OColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: OSizes.iconMd,
              height: OSizes.iconMd,
              image: AssetImage(OImages.facebookLogo),
            ),
          ),
        ),
      ],
    );
  }
}
