import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/products/cart/add_remove_button.dart';
import 'package:on_time_delivery/common/widgets/products/cart/cart_item.dart';
import 'package:on_time_delivery/common/widgets/texts/product_price_text.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CartItems extends StatelessWidget {
  const CartItems({
    super.key,
    this.showAddRemoveButtons = true,
  });

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 2,
      separatorBuilder: (_, __) => const SizedBox(
        height: OSizes.spaceBtwSections / 4,
      ),
      itemBuilder: (_, index) => Card(
        color: OHelperFunctions.isDarkMode(context)
            ? OColors.darkerGrey
            : OColors.grey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const CartItem(),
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
                        ProductQuantityWithAddRemove(),
                      ],
                    ),
                    ProductPriceText(price: '256'),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
