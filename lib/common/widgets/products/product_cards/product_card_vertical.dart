import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/styles/shadows.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/products/favorite_icon/favorite_icon.dart';
import 'package:on_time_delivery/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:on_time_delivery/common/widgets/texts/product_price_text.dart';
import 'package:on_time_delivery/common/widgets/texts/product_title_text.dart';
import 'package:on_time_delivery/features/shop/controllers/product/product_controller.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/product_detail.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductCardVertical extends StatelessWidget {
  const ProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage = controller.calculateSalePercentage(
      product.price,
      product.salePrice,
    );
    final dark = OHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: product)),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [OShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(OSizes.productImageRadius),
          color: dark ? OColors.darkerGrey : OColors.white,
        ),
        child: Column(
          children: [
            RoundedContainer(
              height: 180,
              width: 180,
              padding: const EdgeInsets.all(OSizes.sm),
              backgroundColor: dark ? OColors.dark : OColors.light,
              child: Stack(
                children: [
                  /// Thumbnail Image
                  Center(
                    child: RoundedImage(
                      imageUrl: product.thumbnail,
                      isNetworkImage: true,
                      applyImageRadius: true,
                    ),
                  ),

                  /// Sale Tag
                  if (salePercentage != null)
                    Positioned(
                      top: 12,
                      child: RoundedContainer(
                        radius: OSizes.sm,
                        backgroundColor: OColors.secondary.withValues(
                          alpha: 0.8,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: OSizes.sm,
                          vertical: OSizes.xs,
                        ),
                        child: Text(
                          '$salePercentage %',
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge!.apply(color: OColors.black),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: FavoriteIcon(productId: product.id),
                  ),
                ],
              ),
            ),
            const SizedBox(height: OSizes.spaceBtwItems / 2),
            Padding(
              padding: const EdgeInsets.only(left: OSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitleText(title: product.title, smallSize: true),
                  const SizedBox(height: OSizes.spaceBtwItems / 2),
                  BrandTitleWithVerifiedIcon(title: product.brand!.name),
                ],
              ),
            ),
            const Spacer(),

            /// Price Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Price
                Flexible(
                  child: Column(
                    children: [
                      if (product.salePrice > 0)
                        Padding(
                          padding: const EdgeInsets.only(left: OSizes.sm),
                          child: Text(
                            '\$ ${product.price}',
                            style: Theme.of(context).textTheme.labelMedium!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(left: OSizes.sm),
                        child: ProductPriceText(
                          price: controller.getProductPrice(product),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: OColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(OSizes.cardRadiusMd),
                      bottomRight: Radius.circular(OSizes.productImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: OSizes.iconLg * 1.2,
                    height: OSizes.iconLg * 1.2,
                    child: Center(
                      child: const Icon(Iconsax.add, color: OColors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
