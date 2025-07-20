import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/layouts/header/header.dart';
import 'package:on_time_delivery/common/widgets/layouts/sidebars/sidebar.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.body});

  final Widget? body;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: const OSidebar(),
      appBar: AppHeader(scaffoldKey: scaffoldKey),
      body: body ?? const SizedBox(),
    );
  }
}
