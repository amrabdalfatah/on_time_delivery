import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/common/widgets/login_signup/form_divider.dart';
import 'package:on_time_delivery/common/widgets/login_signup/social_buttons.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';

import 'widgets/login_form.dart';
import 'widgets/login_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: OSpacingStyle.paddingWithAppbarHeight,
          child: Column(
            children: [
              // Logo, Title and SubTitle
              const LoginHeader(),

              // Form
              const LoginForm(),

              // Divider
              FormDivider(dividerText: OTexts.orSignInWith.capitalize!),
              const SizedBox(height: OSizes.spaceBtwSections),
              
              // Footer
              const SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}

