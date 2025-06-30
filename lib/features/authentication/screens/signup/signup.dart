import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:on_time_delivery/common/widgets/login_signup/form_divider.dart';
import 'package:on_time_delivery/common/widgets/login_signup/social_buttons.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';

import 'widgets/singup_form.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                OTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              // Form
              SignupForm(),

              // Divider
              FormDivider(dividerText: OTexts.orSignUpWith.capitalize!),
              const SizedBox(height: OSizes.spaceBtwItems),

              // Social Buttons
              SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
