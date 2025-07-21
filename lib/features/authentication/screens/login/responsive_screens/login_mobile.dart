import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/features/authentication/screens/login/widgets/login_form.dart';
import 'package:on_time_delivery/features/authentication/screens/login/widgets/login_header.dart';

class LoginScreenMobile extends StatelessWidget {
  const LoginScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: OSpacingStyle.paddingWithAppbarHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo, Title and SubTitle
              const LoginHeader(),

              // Form
              const LoginForm(),

              // Divider
              // FormDivider(dividerText: OTexts.orSignInWith.capitalize!),
              // SizedBox(height: Dimensions.height30),

              // Footer
              // const SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
