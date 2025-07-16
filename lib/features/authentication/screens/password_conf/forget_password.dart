import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:on_time_delivery/features/authentication/screens/password_conf/reset_password.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/validators/validation.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(Dimensions.height20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headings
            Text(
              OTexts.forgetPasswordTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: Dimensions.height15),
            Text(
              OTexts.forgetPasswordSubTitle,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            SizedBox(height: Dimensions.height64),

            // TextField
            Form(
              key: controller.forgetPasswordFormKey,
              child: TextFormField(
                controller: controller.email,
                keyboardType: TextInputType.emailAddress,
                validator: OValidator.validateEmail,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Iconsax.direct_right),
                  labelText: OTexts.email,
                ),
              ),
            ),
            SizedBox(height: Dimensions.height30),

            // Submit Buttons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.sendPasswordResetEmail(),
                child: const Text(OTexts.submit),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
