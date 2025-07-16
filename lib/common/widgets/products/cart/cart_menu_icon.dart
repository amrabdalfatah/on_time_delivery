import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/screens/cart/cart.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CartCounterIcon extends StatelessWidget {
  const CartCounterIcon({super.key, this.iconColor});

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CartController());
    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(() => const CartScreen()),
          icon: Icon(
            Iconsax.shopping_bag,
            color:
                iconColor ??
                (OHelperFunctions.isDarkMode(context)
                    ? OColors.white
                    : OColors.dark),
          ),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: Dimensions.height15,
            height: Dimensions.height15,
            decoration: BoxDecoration(
              color: OColors.black,
              borderRadius: BorderRadius.circular(Dimensions.height100),
            ),
            child: Center(
              child: Obx(
                () => Text(
                  controller.noOfCartItems.value.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    color: OColors.white,
                    fontSizeFactor: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
