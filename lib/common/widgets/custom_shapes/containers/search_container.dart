import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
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
    this.margin = const EdgeInsets.symmetric(horizontal: OSizes.defaultSpace),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: ODeviceUtils.getScreenWidth(context),
        padding: const EdgeInsets.all(OSizes.md),
        margin: margin,
        decoration: BoxDecoration(
          color: showBackground
              ? dark
                  ? OColors.dark
                  : OColors.light
              : Colors.transparent,
          borderRadius: BorderRadius.circular(
            OSizes.borderRadiusLg,
          ),
          border: showBorder ? Border.all(color: OColors.grey) : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: OColors.darkGrey,
            ),
            const SizedBox(width: OSizes.spaceBtwItems),
            Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
