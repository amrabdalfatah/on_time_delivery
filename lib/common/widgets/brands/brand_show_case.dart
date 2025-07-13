import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_card.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/features/shop/models/brand_model.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class BrandShowcase extends StatelessWidget {
  const BrandShowcase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return RoundedContainer(
      showBorder: true,
      borderColor: OColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: const EdgeInsets.all(OSizes.md),
      margin: const EdgeInsets.only(bottom: OSizes.spaceBtwItems),
      child: Column(
        children: [
          BrandCard(showBorder: false, brand: BrandModel.empty()),
          const SizedBox(height: OSizes.spaceBtwItems),
          Row(
            children: images
                .map((image) => brandTopProductImageWidget(image, context))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: RoundedContainer(
        height: 100,
        backgroundColor: OHelperFunctions.isDarkMode(context)
            ? OColors.darkerGrey
            : OColors.light,
        margin: const EdgeInsets.only(right: OSizes.sm),
        padding: const EdgeInsets.all(OSizes.md),
        child: Image(fit: BoxFit.contain, image: AssetImage(image)),
      ),
    );
  }
}
