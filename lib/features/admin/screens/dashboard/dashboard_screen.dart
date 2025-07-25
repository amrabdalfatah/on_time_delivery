import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/layouts/templates/site_layout.dart';

import 'responsive_designs/dashboard_desktop.dart';
import 'responsive_designs/dashboard_mobile.dart';
import 'responsive_designs/dashboard_tablet.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(
      desktop: DashboardDesktopScreen(),
      tablet: DashboardTabletScreen(),
      mobile: DashboardMobileScreen(),
    );
  }
}
