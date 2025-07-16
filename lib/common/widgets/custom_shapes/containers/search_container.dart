import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class SearchContainer extends StatelessWidget {
  const SearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
    this.margin,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final double? margin;

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: ODeviceUtils.getScreenWidth(context),
        padding: EdgeInsets.all(Dimensions.height15),
        margin: EdgeInsets.symmetric(horizontal: margin ?? Dimensions.height20),
        decoration: BoxDecoration(
          color: showBackground
              ? dark
                    ? OColors.dark
                    : OColors.light
              : Colors.transparent,
          borderRadius: BorderRadius.circular(Dimensions.radius15),
          border: showBorder ? Border.all(color: OColors.grey) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: OColors.darkGrey),
            SizedBox(width: Dimensions.height15),
            Text(text, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
