import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/layouts/templates/site_layout.dart';
import 'package:on_time_delivery/features/authentication/screens/password_conf/responsive_screens/forget_password_mobile.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(useLayout: false, mobile: ForgetPasswordScreenMobile());
  }
}
