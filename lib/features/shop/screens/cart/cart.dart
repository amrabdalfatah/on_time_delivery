import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/loaders/animation_loader.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:on_time_delivery/features/shop/screens/checkout/checkout.dart';
import 'package:on_time_delivery/navigation_menu.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    return Scaffold(
      appBar: OAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Obx(() {
        final emptyWidget = AnimationLoaderWidget(
          text: 'Whoops! Cart is EMPTY',
          animation: OImages.appLogoPng,
          showAction: true,
          actionText: 'Let\'s fill it',
          onActionPressed: () => Get.off(() => const NavigationMenu()),
        );
        return cartController.cartItems.isEmpty
            ? emptyWidget
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(OSizes.defaultSpace),
                  child: CartItems(),
                ),
              );
      }),
      bottomNavigationBar: Obx(
        () => cartController.cartItems.isEmpty
            ? SizedBox()
            : Padding(
                padding: const EdgeInsets.all(OSizes.defaultSpace / 3),
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const CheckoutScreen());
                  },
                  child: Obx(
                    () => Text(
                      'Checkout \$${cartController.totalCartPrice.value}',
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
