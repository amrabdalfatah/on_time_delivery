import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/bindings/general_bindings.dart';
import 'package:on_time_delivery/routes/app_routes.dart';
import 'package:on_time_delivery/routes/routes.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'On Time',
      initialBinding: GeneralBindings(),
      themeMode: ThemeMode.system,
      theme: OAppTheme.lightTheme,
      darkTheme: OAppTheme.darkTheme,
      getPages: AppRoutes.pages,
      initialRoute: ORoutes.login,
      unknownRoute: GetPage(
        name: '/page-not-found',
        page: () => const Scaffold(body: Center(child: Text("Page Not Found"))),
      ),
      home: const Scaffold(
        backgroundColor: OColors.primary,
        body: Center(child: CircularProgressIndicator(color: OColors.white)),
      ),
    );
  }
}
