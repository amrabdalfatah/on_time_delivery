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
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/product/product_controller.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/product_detail.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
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
        width: Dimensions.height100 * 1.8,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [OShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(Dimensions.height15),
          color: dark ? OColors.darkerGrey : OColors.white,
        ),
        child: Column(
          children: [
            RoundedContainer(
              height: Dimensions.height100 * 1.8,
              width: Dimensions.height100 * 1.8,
              padding: EdgeInsets.all(Dimensions.width4 * 2),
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
                        radius: Dimensions.width4 * 2,
                        backgroundColor: OColors.secondary.withValues(
                          alpha: 0.8,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.width4 * 2,
                          vertical: Dimensions.width4,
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
            SizedBox(height: Dimensions.width4 * 2),
            Padding(
              padding: EdgeInsets.only(left: Dimensions.width4 * 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitleText(title: product.title, smallSize: true),
                  SizedBox(height: Dimensions.width4 * 2),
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
                          padding: EdgeInsets.only(left: Dimensions.width4 * 2),
                          child: Text(
                            '\$ ${product.price}',
                            style: Theme.of(context).textTheme.labelMedium!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                        ),
                      Padding(
                        padding: EdgeInsets.only(left: Dimensions.width4 * 2),
                        child: ProductPriceText(
                          price: controller.getProductPrice(product),
                        ),
                      ),
                    ],
                  ),
                ),
                ProductCardAddToCartButton(product: product),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCardAddToCartButton extends StatelessWidget {
  const ProductCardAddToCartButton({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    return InkWell(
      onTap: () {
        final cartItem = cartController.convertToCartItem(product, 1);
        cartController.addOneToCart(cartItem);
      },
      child: Obx(() {
        final productQuantityInCart = cartController.getProductQuantityInCart(
          product.id,
        );
        return Container(
          decoration: BoxDecoration(
            color: productQuantityInCart > 0 ? OColors.primary : OColors.dark,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Dimensions.width4 * 3),
              bottomRight: Radius.circular(Dimensions.width4 * 4),
            ),
          ),
          child: SizedBox(
            width: Dimensions.height30 * 1.2,
            height: Dimensions.height30 * 1.2,
            child: Center(
              child: productQuantityInCart > 0
                  ? Text(
                      productQuantityInCart.toString(),
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.apply(color: OColors.white),
                    )
                  : const Icon(Iconsax.add, color: OColors.white),
            ),
          ),
        );
      }),
    );
  }
}
