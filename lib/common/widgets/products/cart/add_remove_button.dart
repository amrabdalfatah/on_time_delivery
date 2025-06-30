import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductQuantityWithAddRemove extends StatelessWidget {
  const ProductQuantityWithAddRemove({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: OSizes.md,
          color: OHelperFunctions.isDarkMode(context)
              ? OColors.white
              : OColors.black,
          backgroundColor: OHelperFunctions.isDarkMode(context)
              ? OColors.darkerGrey
              : OColors.light,
        ),
        const SizedBox(width: OSizes.spaceBtwItems),
        Text('2', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(width: OSizes.spaceBtwItems),
        CircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: OSizes.md,
          color: OColors.white,
          backgroundColor: OColors.primary,
        ),
      ],
    );
  }
}
