import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/products/cart/coupon_widget.dart';
import 'package:on_time_delivery/common/widgets/success_screen/success_screen.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/product/order_controller.dart';
import 'package:on_time_delivery/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:on_time_delivery/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:on_time_delivery/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:on_time_delivery/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:on_time_delivery/navigation_menu.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';
import 'package:on_time_delivery/utils/helpers/pricing_calculator.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final subTotal = controller.totalCartPrice.value;
    final orderController = Get.put(OrderController());
    final totalAmount = OPricingCalculator.calculateTotalPrice(subTotal, 'EG');
    final dark = OHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: OAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              /// Items in Cart
              CartItems(showAddRemoveButtons: false),
              const SizedBox(height: OSizes.spaceBtwSections),

              /// Coupon TextField
              // CouponCode(),
              // const SizedBox(height: OSizes.spaceBtwSections),

              /// Billing Section
              RoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(OSizes.md),
                backgroundColor: dark ? OColors.black : OColors.white,
                child: Column(
                  children: [
                    /// Pricing
                    BillingAmountSection(),
                    const SizedBox(height: OSizes.spaceBtwItems),

                    /// Divider
                    const Divider(),
                    const SizedBox(height: OSizes.spaceBtwItems),

                    /// Payment Methods
                    const BillingPaymentSection(),
                    const SizedBox(height: OSizes.spaceBtwItems),

                    /// Address
                    const BillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      /// Order
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(OSizes.defaultSpace / 3),
        child: ElevatedButton(
          onPressed: subTotal > 0
              ? () => orderController.processOrder(totalAmount)
              : () => OLoaders.warningSnackBar(
                  title: 'Empty Cart',
                  message: 'Add items in the cart in order to proceed.',
                ),
          child: Text('Checkout \$$totalAmount'),
        ),
      ),
    );
  }
}
