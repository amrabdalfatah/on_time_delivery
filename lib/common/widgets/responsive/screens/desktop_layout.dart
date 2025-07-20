import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/layouts/header/header.dart';
import 'package:on_time_delivery/common/widgets/layouts/sidebars/sidebar.dart';

class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key, this.body});

  final Widget? body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Expanded(child: OSidebar()),
          Expanded(
            flex: 5,
            child: Column(
              children: [
                /// Header
                const AppHeader(),

                /// Body
                body ?? const SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
