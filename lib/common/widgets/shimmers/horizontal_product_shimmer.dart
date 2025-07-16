import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class HorizontalProductShimmer extends StatelessWidget {
  const HorizontalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.height30),
      height: Dimensions.height100 * 1.2,
      child: ListView.separated(
        itemCount: itemCount,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) =>
            SizedBox(width: Dimensions.height15),
        itemBuilder: (_, __) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Image
            ShimmerEffect(
              width: Dimensions.height100 * 1.2,
              height: Dimensions.height100 * 1.2,
            ),
            SizedBox(width: Dimensions.height15),

            /// Text
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: Dimensions.width4 * 2),
                ShimmerEffect(
                  width: Dimensions.height100 * 1.6,
                  height: Dimensions.height15,
                ),
                SizedBox(height: Dimensions.width4 * 2),
                ShimmerEffect(
                  width: Dimensions.height100 * 1.1,
                  height: Dimensions.height15,
                ),
                SizedBox(height: Dimensions.width4 * 2),
                ShimmerEffect(
                  width: Dimensions.height80,
                  height: Dimensions.height15,
                ),
                Spacer(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
