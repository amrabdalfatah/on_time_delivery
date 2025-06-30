import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/features/authentication/controllers/signup/signup_controller.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/validators/validation.dart';

import 'terms_conditions_checkbox.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  keyboardType: TextInputType.text,
                  validator: (value) =>
                      OValidator.validateEmptyText('First Name', value),
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: OTexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: OSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  keyboardType: TextInputType.text,
                  validator: (value) =>
                      OValidator.validateEmptyText('Last Name', value),
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: OTexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OSizes.spaceBtwInputFields),

          /// User Name
          TextFormField(
            controller: controller.userName,
            keyboardType: TextInputType.text,
            validator: (value) =>
                OValidator.validateEmptyText('Username', value),
            decoration: const InputDecoration(
              labelText: OTexts.userName,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: OSizes.spaceBtwInputFields),

          /// Email
          TextFormField(
            controller: controller.email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => OValidator.validateEmail(value),
            decoration: const InputDecoration(
              labelText: OTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          const SizedBox(height: OSizes.spaceBtwInputFields),

          /// Phone Number
          TextFormField(
            controller: controller.phoneNumber,
            keyboardType: TextInputType.phone,
            validator: (value) => OValidator.validatePhoneNumber(value),
            decoration: const InputDecoration(
              labelText: OTexts.phoneNumber,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: OSizes.spaceBtwInputFields),

          /// Password
          Obx(
            () => TextFormField(
              controller: controller.password,
              keyboardType: TextInputType.visiblePassword,
              validator: (value) => OValidator.validatePassword(value),
              obscureText: controller.hidePassword.value,
              decoration: InputDecoration(
                labelText: OTexts.password,
                prefixIcon: const Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value =
                      !controller.hidePassword.value,
                  icon: Icon(
                    controller.hidePassword.value
                        ? Iconsax.eye_slash
                        : Iconsax.eye,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: OSizes.spaceBtwInputFields),

          /// Terms and Conditions
          const TermsAndConditionCheckBox(),
          const SizedBox(height: OSizes.spaceBtwSections),

          /// Sign Up Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.signup(),
              child: const Text(OTexts.createAccount),
            ),
          ),
          const SizedBox(height: OSizes.spaceBtwItems),
        ],
      ),
    );
  }
}
