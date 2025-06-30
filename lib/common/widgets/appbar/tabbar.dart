import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class Tabbar extends StatelessWidget implements PreferredSizeWidget {
  const Tabbar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? OColors.black : OColors.white,
      child: TabBar(
        tabs: tabs,
        isScrollable: true,
        indicatorColor: OColors.primary,
        labelColor: dark ? OColors.white : OColors.primary,
        unselectedLabelColor: OColors.darkGrey,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(ODeviceUtils.getAppBarHeight());
}
