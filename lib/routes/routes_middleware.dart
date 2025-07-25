import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';

import 'routes.dart';

class ORouteMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    return AuthenticationRepository.instance.isAuthenticated
        ? null
        : const RouteSettings(name: ORoutes.login);
  }
}
