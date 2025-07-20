import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/layouts/sidebars/sidebar_controller.dart';
import 'package:on_time_delivery/routes/routes.dart';
// import 'package:on_time_delivery/routes/routes.dart';

class RouteObserver extends GetObserver {
  @override
  void didPop(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    final sidebarController = Get.put(SidebarController());

    if (previousRoute != null) {
      for (var routeName in ORoutes.sidebarMenuItems) {
        if (previousRoute.settings.name == routeName) {
          sidebarController.activeItem.value = routeName;
        }
      }
    }
  }

  @override
  void didPush(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    // final sidebarController = Get.put(SidebarController());
    //
    // if(route != null) {
    //   for (var routeName in ORoutes.sideMenuItems) {
    //     if(route.settings.name == routeName) {
    //       sidebarController.activeItem.value = routeName;
    //     }
    //   }
    // }
  }
}
