import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/validators/validation.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controllerForget = Get.put(ForgetPasswordController());
    return Scaffold(
      body: Padding(
        padding: OSpacingStyle.paddingWithAppbarHeight,
        child: Form(
          key: controllerForget.forgetPasswordFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Headings
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Iconsax.arrow_left),
                    onPressed: () => Get.back(),
                  ),
                  SizedBox(width: Dimensions.width10),
                  Text(
                    OTexts.forgetPasswordTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              SizedBox(height: Dimensions.height15),
              Text(
                OTexts.forgetPasswordSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: Dimensions.height64),

              // TextField
              TextFormField(
                controller: controllerForget.emailForget,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => OValidator.validateEmail(value),
                decoration: const InputDecoration(
                  labelText: OTexts.email,
                  prefixIcon: Icon(Iconsax.direct),
                ),
              ),
              SizedBox(height: Dimensions.height50),

              // Submit Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => controllerForget.sendPasswordResetEmail(),
                  child: const Text(OTexts.submit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
