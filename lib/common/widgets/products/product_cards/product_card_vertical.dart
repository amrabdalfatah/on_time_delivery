import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/styles/shadows.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:on_time_delivery/common/widgets/texts/product_price_text.dart';
import 'package:on_time_delivery/common/widgets/texts/product_title_text.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/product_detail.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductCardVertical extends StatelessWidget {
  const ProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () => Get.to(() => const ProductDetailScreen()),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [OShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(OSizes.productImageRadius),
          color: dark ? OColors.darkerGrey : OColors.white,
        ),
        child: Column(
          children: [
            RoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(OSizes.sm),
              backgroundColor: dark ? OColors.dark : OColors.light,
              child: Stack(
                children: [
                  const RoundedImage(
                    imageUrl: OImages.appLogo,
                    applyImageRadius: true,
                  ),
                  Positioned(
                    top: 12,
                    child: RoundedContainer(
                      radius: OSizes.sm,
                      backgroundColor: OColors.secondary.withValues(alpha: 0.8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: OSizes.sm,
                        vertical: OSizes.xs,
                      ),
                      child: Text(
                        '25%',
                        style: Theme.of(context).textTheme.labelLarge!.apply(
                              color: OColors.black,
                            ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: CircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: OSizes.spaceBtwItems / 2),
            Padding(
              padding: const EdgeInsets.only(left: OSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitleText(
                    title: 'Green Nike Air Shoes',
                    smallSize: true,
                  ),
                  const SizedBox(height: OSizes.spaceBtwItems / 2),
                  BrandTitleWithVerifiedIcon(title: 'Nike'),
                ],
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: OSizes.sm),
                  child: ProductPriceText(price: '35.0'),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: OColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(OSizes.cardRadiusMd),
                      bottomRight: Radius.circular(OSizes.productImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: OSizes.iconLg * 1.2,
                    height: OSizes.iconLg * 1.2,
                    child: Center(
                      child: const Icon(
                        Iconsax.add,
                        color: OColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
