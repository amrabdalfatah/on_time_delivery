import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/success_screen/success_screen.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

import '../../controllers/signup/verify_email_controller.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.email});

  final String? email;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => AuthenticationRepository.instance.logout(),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Dimensions.height20),
          child: Column(
            children: [
              // Image
              Image(
                image: AssetImage(OImages.appLogoPng),
                width: OHelperFunctions.screenWidth() * 0.6,
              ),
              SizedBox(height: Dimensions.height30),

              // Title and SubTitle
              Text(
                OTexts.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Dimensions.height15),
              Text(
                email ?? '',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Dimensions.height15),
              Text(
                OTexts.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Dimensions.height30),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(
                    () => SuccessScreen(
                      image: OImages.appLogoPng,
                      title: OTexts.yourAccountCreatedTitle,
                      subTitle: OTexts.yourAccountCreatedSubTitle,
                      onPressed: () =>
                          controller.checkEmailVerificationStatus(),
                    ),
                  ),
                  child: const Text(OTexts.oContinue),
                ),
              ),
              SizedBox(height: Dimensions.height15),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => controller.sendEmailVerification(),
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
