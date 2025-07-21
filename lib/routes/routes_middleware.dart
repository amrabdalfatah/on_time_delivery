import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'routes.dart';

class ORouteMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final isAuthenticated = false;
    return isAuthenticated ? null : const RouteSettings(name: ORoutes.login);
  }
}
