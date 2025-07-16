import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/products/cart/add_remove_button.dart';
import 'package:on_time_delivery/common/widgets/products/cart/cart_item.dart';
import 'package:on_time_delivery/common/widgets/texts/product_price_text.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        itemCount: cartController.cartItems.length,
        separatorBuilder: (_, __) =>
            const SizedBox(height: OSizes.spaceBtwSections / 4),
        itemBuilder: (_, index) => Obx(() {
          final item = cartController.cartItems[index];
          return Card(
            color: OHelperFunctions.isDarkMode(context)
                ? OColors.darkerGrey
                : OColors.grey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  CartItem(cartItem: item),
                  if (showAddRemoveButtons)
                    const SizedBox(height: OSizes.spaceBtwItems),
                  if (showAddRemoveButtons)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const SizedBox(width: 70),

                            /// Add Remove Buttons
                            ProductQuantityWithAddRemove(
                              quantity: item.quantity,
                              add: () => cartController.addOneToCart(item),
                              remove: () =>
                                  cartController.removeOneFromCart(item),
                            ),
                          ],
                        ),
                        ProductPriceText(
                          price: (item.price * item.quantity).toStringAsFixed(
                            1,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
