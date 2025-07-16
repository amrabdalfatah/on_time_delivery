import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

import '../../../utils/constants/dimensions.dart';

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimensions.height80,
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: itemCount,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => SizedBox(width: Dimensions.height15),
        itemBuilder: (_, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              ShimmerEffect(
                width: Dimensions.height50,
                height: Dimensions.height50,
                radius: Dimensions.height50,
              ),
              SizedBox(height: Dimensions.width4 * 2),

              /// Text
              ShimmerEffect(
                width: Dimensions.height50,
                height: Dimensions.width4 * 2,
              ),
            ],
          );
        },
      ),
    );
  }
}
