import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class PrimaryHeaderContainer extends StatelessWidget {
  const PrimaryHeaderContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CurvedEdgeWidget(
      child: Container(
        color: OColors.primary,
        child: Stack(
          children: [
            Positioned(
              top: -Dimensions.height100 - Dimensions.height50,
              right:
                  -Dimensions.height100 -
                  Dimensions.height100 -
                  Dimensions.height50,
              child: CircularContainer(
                backgroundColor: OColors.textWhite.withValues(alpha: 0.1),
              ),
            ),
            Positioned(
              top: Dimensions.height100,
              right:
                  -Dimensions.height100 -
                  Dimensions.height100 -
                  Dimensions.height100,
              child: CircularContainer(
                backgroundColor: OColors.textWhite.withValues(alpha: 0.1),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
