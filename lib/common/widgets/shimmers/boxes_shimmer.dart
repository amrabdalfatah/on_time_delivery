import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class BoxesShimmer extends StatelessWidget {
  const BoxesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ShimmerEffect(
                width: Dimensions.height100 * 1.5,
                height: Dimensions.height100 * 1.1,
              ),
            ),
            SizedBox(width: Dimensions.height15),
            Expanded(
              child: ShimmerEffect(
                width: Dimensions.height100 * 1.5,
                height: Dimensions.height100 * 1.1,
              ),
            ),
            SizedBox(width: Dimensions.height15),
            Expanded(
              child: ShimmerEffect(
                width: Dimensions.height100 * 1.5,
                height: Dimensions.height100 * 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
