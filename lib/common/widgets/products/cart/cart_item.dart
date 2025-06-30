import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:on_time_delivery/common/widgets/texts/product_title_text.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Image
        RoundedImage(
          imageUrl: OImages.appLogoPng,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(OSizes.sm),
          backgroundColor: OHelperFunctions.isDarkMode(context)
              ? OColors.darkerGrey
              : OColors.light,
        ),
        const SizedBox(width: OSizes.spaceBtwItems),

        /// Title, Price
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandTitleWithVerifiedIcon(title: 'Nike'),
              const Flexible(
                child: ProductTitleText(
                  title: 'Black Sports shoes',
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
