import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/common/widgets/layouts/templates/site_layout.dart';
import 'package:on_time_delivery/features/authentication/screens/login/responsive_screens/login_desktop_tablet.dart';
import 'package:on_time_delivery/features/authentication/screens/login/responsive_screens/login_mobile.dart';

import 'widgets/login_form.dart';
import 'widgets/login_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteTemplate(
      useLayout: false,
      desktop: LoginScreenDesktopTablet(),
      mobile: LoginScreenMobile(),
    );
  }
}
