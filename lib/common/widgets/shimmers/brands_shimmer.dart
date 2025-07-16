import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

import '../layouts/grid_layout.dart';

class BrandsShimmer extends StatelessWidget {
  const BrandsShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridLayout(
      itemCount: itemCount,
      mainAxisExtent: Dimensions.height80,
      itemBuilder: (_, __) {
        return ShimmerEffect(
          width: Dimensions.height100 * 3,
          height: Dimensions.height80,
        );
      },
    );
  }
}
