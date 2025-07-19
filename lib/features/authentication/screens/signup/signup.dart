import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:on_time_delivery/common/widgets/login_signup/form_divider.dart';
import 'package:on_time_delivery/common/widgets/login_signup/social_buttons.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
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
          padding: EdgeInsets.all(Dimensions.height20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                OTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: Dimensions.height30),

              // Form
              SignupForm(),

              // Divider
              // FormDivider(dividerText: OTexts.orSignUpWith.capitalize!),
              // SizedBox(height: Dimensions.height15),

              // Social Buttons
              // SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
