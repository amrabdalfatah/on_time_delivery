import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/common/widgets/layouts/templates/login_template.dart';
import 'package:on_time_delivery/features/authentication/screens/login/widgets/login_form.dart';
import 'package:on_time_delivery/features/authentication/screens/login/widgets/login_header.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class LoginScreenDesktopTablet extends StatelessWidget {
  const LoginScreenDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginTemplate(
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
    );
  }
}
