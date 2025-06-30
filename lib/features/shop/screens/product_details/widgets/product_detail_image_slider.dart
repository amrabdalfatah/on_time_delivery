import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return CurvedEdgeWidget(
      child: Container(
        color: dark ? OColors.darkerGrey : OColors.light,
        child: Stack(
          children: [
            const SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(
                  OSizes.productImageRadius * 2,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(OImages.appLogo),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 30,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: 6,
                  separatorBuilder: (_, __) => const SizedBox(
                    width: OSizes.spaceBtwItems,
                  ),
                  itemBuilder: (_, index) {
                    return RoundedImage(
                      width: 80,
                      backgroundColor: dark ? OColors.dark : OColors.white,
                      border: Border.all(color: OColors.primary),
                      padding: const EdgeInsets.all(OSizes.sm),
                      imageUrl: OImages.appLogo,
                    );
                  },
                ),
              ),
            ),
            // AppBar Icon
            const OAppBar(
              showBackArrow: true,
              actions: [
                CircularIcon(
                  icon: Iconsax.heart5,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
