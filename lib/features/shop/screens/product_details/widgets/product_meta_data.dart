import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/images/circular_image.dart';
import 'package:on_time_delivery/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:on_time_delivery/common/widgets/texts/product_price_text.dart';
import 'package:on_time_delivery/common/widgets/texts/product_title_text.dart';
import 'package:on_time_delivery/features/shop/controllers/product/product_controller.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/enums.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage = controller.calculateSalePercentage(
      product.price,
      product.salePrice,
    );
    final dark = OHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Price and Sale Price
        Row(
          children: [
            if (salePercentage != null)
              RoundedContainer(
                radius: OSizes.sm,
                backgroundColor: OColors.secondary.withValues(alpha: 0.8),
                padding: const EdgeInsets.symmetric(
                  horizontal: OSizes.sm,
                  vertical: OSizes.xs,
                ),
                child: Text(
                  '$salePercentage%',
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge!.apply(color: OColors.black),
                ),
              ),
            if (salePercentage != null)
              const SizedBox(width: OSizes.spaceBtwItems),

            /// Price
            if (product.salePrice > 0)
              Text(
                '\$${product.price}',
                style: Theme.of(context).textTheme.titleSmall!.apply(
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            if (product.salePrice > 0)
              const SizedBox(width: OSizes.spaceBtwItems),
            ProductPriceText(
              price: controller.getProductPrice(product),
              isLarge: true,
            ),
          ],
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 1.5),

        /// Title
        ProductTitleText(title: product.title),
        const SizedBox(height: OSizes.spaceBtwItems / 1.5),

        /// Stack Status
        Row(
          children: [
            const ProductTitleText(title: 'Status:'),
            const SizedBox(width: OSizes.spaceBtwItems),
            Text(
              controller.getProductStockStatus(product.stock),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 1.5),

        /// Brand
        Row(
          children: [
            CircularImage(
              image: product.brand != null
                  ? product.brand!.image
                  : OImages.appLogoPng,
              width: 32,
              height: 32,
              isNetworkImage: product.brand != null,
              // overlayColor: dark ? OColors.white : OColors.black,
            ),
            const SizedBox(width: OSizes.spaceBtwItems / 2),
            BrandTitleWithVerifiedIcon(
              title: product.brand != null ? product.brand!.name : '',
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
