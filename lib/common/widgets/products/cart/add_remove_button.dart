import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductQuantityWithAddRemove extends StatelessWidget {
  const ProductQuantityWithAddRemove({
    super.key,
    required this.quantity,
    this.add,
    this.remove,
  });

  final int quantity;
  final VoidCallback? add, remove;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularIcon(
          icon: Iconsax.minus,
          width: Dimensions.height30,
          height: Dimensions.height30,
          size: Dimensions.height15,
          color: OHelperFunctions.isDarkMode(context)
              ? OColors.white
              : OColors.black,
          backgroundColor: OHelperFunctions.isDarkMode(context)
              ? OColors.darkerGrey
              : OColors.light,
          onPressed: remove,
        ),
        SizedBox(width: Dimensions.height15),
        Text(
          quantity.toString(),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(width: Dimensions.height15),
        CircularIcon(
          icon: Iconsax.add,
          width: Dimensions.height30,
          height: Dimensions.height30,
          size: Dimensions.height15,
          color: OColors.white,
          backgroundColor: OColors.primary,
          onPressed: add,
        ),
      ],
    );
  }
}
