import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/features/authentication/controllers/login/login_controller.dart';
import 'package:on_time_delivery/features/authentication/screens/password_conf/forget_password.dart';
import 'package:on_time_delivery/features/authentication/screens/signup/signup.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';
import 'package:on_time_delivery/utils/validators/validation.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: Dimensions.height30),
        child: Column(
          children: [
            /// Email
            TextFormField(
              controller: controller.email,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => OValidator.validateEmail(value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: OTexts.email,
              ),
            ),
            SizedBox(height: Dimensions.height15),

            /// Password
            Obx(
              () => TextFormField(
                controller: controller.password,
                keyboardType: TextInputType.visiblePassword,
                obscureText: controller.hidePassword.value,
                validator: (value) =>
                    OValidator.validateEmptyText('Password', value),
                decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.password_check),
                  labelText: OTexts.password,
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
            SizedBox(height: Dimensions.height15),

            /// Remember Me and Forgot Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: (value) => controller.rememberMe.value =
                            !controller.rememberMe.value,
                      ),
                    ),
                    const Text(OTexts.rememberMe),
                  ],
                ),
                // Fotgot Password
                if (ODeviceUtils.isMobileScreen(context))
                  TextButton(
                    onPressed: () => Get.to(() => const ForgetPasswordScreen()),
                    child: const Text(OTexts.forgotPassword),
                  ),
              ],
            ),
            SizedBox(height: Dimensions.height30),

            /// Sign In Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.emailAndPasswordSignIn(),
                child: const Text(OTexts.signIn),
              ),
            ),
            SizedBox(height: Dimensions.height15),

            /// Create Account
            if (ODeviceUtils.isMobileScreen(context))
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Get.to(
                    () => const SignupScreen(),
                  ), // Add your sign in logic here
                  child: const Text(OTexts.createAccount),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
