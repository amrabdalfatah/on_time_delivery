import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class BottomAddToCartWidget extends StatelessWidget {
  const BottomAddToCartWidget({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    cartController.updateAlreadyAddedProductCount(product);
    final dark = OHelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OSizes.defaultSpace,
        vertical: OSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? OColors.darkerGrey : OColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(OSizes.cardRadiusLg),
          topRight: Radius.circular(OSizes.cardRadiusLg),
        ),
      ),
      child: Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircularIcon(
                  icon: Iconsax.minus,
                  backgroundColor: OColors.darkGrey,
                  width: 40,
                  height: 40,
                  color: OColors.white,
                  onPressed: cartController.productQuantityInCart.value <= 1
                      ? null
                      : () => cartController.productQuantityInCart.value -= 1,
                ),
                const SizedBox(width: OSizes.spaceBtwItems),
                Text(
                  cartController.productQuantityInCart.value.toString(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(width: OSizes.spaceBtwItems),
                CircularIcon(
                  icon: Iconsax.add,
                  backgroundColor: OColors.black,
                  width: 40,
                  height: 40,
                  color: OColors.white,
                  onPressed: () =>
                      cartController.productQuantityInCart.value += 1,
                ),
              ],
            ),
            ElevatedButton(
              onPressed: cartController.productQuantityInCart.value < 1
                  ? null
                  : () => cartController.addToCart(product),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(OSizes.md),
                backgroundColor: OColors.black,
                side: const BorderSide(color: OColors.black),
              ),
              child: Text(
                'Add to Cart',
                style: TextStyle(
                  color: cartController.productQuantityInCart.value < 1
                      ? Colors.black
                      : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
