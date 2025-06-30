import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/widgets/waiting_new_version.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        WaitingNewVersion(),
      ],
    );
  }
}
