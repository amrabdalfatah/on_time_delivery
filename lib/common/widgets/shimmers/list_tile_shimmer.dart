import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class ListTileShimmer extends StatelessWidget {
  const ListTileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ShimmerEffect(
              width: Dimensions.height50,
              height: Dimensions.height50,
              radius: Dimensions.height50,
            ),
            SizedBox(width: Dimensions.height15),
            Column(
              children: [
                ShimmerEffect(
                  width: Dimensions.height100,
                  height: Dimensions.height15,
                ),
                SizedBox(height: Dimensions.height15 / 2),
                ShimmerEffect(
                  width: Dimensions.height80,
                  height: Dimensions.width4 * 3,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
