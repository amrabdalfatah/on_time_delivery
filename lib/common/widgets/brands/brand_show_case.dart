import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_card.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/features/shop/models/brand_model.dart';
import 'package:on_time_delivery/features/shop/screens/brand/brand_products.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class BrandShowcase extends StatelessWidget {
  const BrandShowcase({super.key, required this.images, required this.brand});

  final List<String> images;
  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => BrandProducts(brand: brand)),
      child: RoundedContainer(
        showBorder: true,
        borderColor: OColors.darkGrey,
        backgroundColor: Colors.transparent,
        // padding: const EdgeInsets.all(OSizes.md),
        padding: EdgeInsets.all(Dimensions.height15),
        // margin: const EdgeInsets.only(bottom: OSizes.spaceBtwItems),
        margin: EdgeInsets.only(bottom: Dimensions.height15),
        child: Column(
          children: [
            BrandCard(showBorder: false, brand: brand),
            // const SizedBox(height: OSizes.spaceBtwItems),
            SizedBox(height: Dimensions.height15),
            Row(
              children: images
                  .map((image) => brandTopProductImageWidget(image, context))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: RoundedContainer(
        // height: 100,
        height: Dimensions.height100,
        backgroundColor: OHelperFunctions.isDarkMode(context)
            ? OColors.darkerGrey
            : OColors.light,
        // margin: const EdgeInsets.only(right: OSizes.sm),
        // padding: const EdgeInsets.all(OSizes.md),
        margin: EdgeInsets.only(right: Dimensions.height10),
        padding: EdgeInsets.all(Dimensions.height15),
        child: CachedNetworkImage(
          fit: BoxFit.contain,
          imageUrl: image,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              ShimmerEffect(
                width: Dimensions.height100,
                height: Dimensions.height100,
              ),
          // const ShimmerEffect(width: 100, height: 100),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}
