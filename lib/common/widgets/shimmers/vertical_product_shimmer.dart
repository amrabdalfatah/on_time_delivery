import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/layouts/grid_layout.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class VerticalProductShimmer extends StatelessWidget {
  const VerticalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridLayout(
      itemCount: itemCount,
      itemBuilder: (_, __) => SizedBox(
        width: Dimensions.height100 * 1.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image
            ShimmerEffect(
              width: Dimensions.height100 * 1.8,
              height: Dimensions.height100 * 1.8,
            ),
            SizedBox(height: Dimensions.height15),

            /// Text
            ShimmerEffect(
              width: Dimensions.height100 * 1.6,
              height: Dimensions.height15,
            ),
            SizedBox(height: Dimensions.height15 / 2),
            ShimmerEffect(
              width: Dimensions.height100 * 1.1,
              height: Dimensions.height15,
            ),
          ],
        ),
      ),
    );
  }
}
