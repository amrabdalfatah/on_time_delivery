import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/success_screen/success_screen.dart';
import 'package:on_time_delivery/features/authentication/screens/login/login.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => const LoginScreen()),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              // Image
              Image(
                image: AssetImage(OImages.appLogoPng),
                width: OHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              // Title and SubTitle
              Text(
                OTexts.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: OSizes.spaceBtwItems),
              Text(
                "support@ontime.com",
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: OSizes.spaceBtwItems),
              Text(
                OTexts.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(
                    () => SuccessScreen(
                      image: OImages.appLogoPng,
                      title: OTexts.yourAccountCreatedTitle,
                      subTitle: OTexts.yourAccountCreatedSubTitle,
                      onPressed: () => Get.offAll(() => const LoginScreen()),
                    ),
                  ),
                  child: const Text(OTexts.oContinue),
                ),
              ),
              const SizedBox(height: OSizes.spaceBtwItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(OTexts.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
