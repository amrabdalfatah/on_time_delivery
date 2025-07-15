import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:on_time_delivery/common/widgets/icons/circular_icon.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/products/favorite_icon/favorite_icon.dart';
import 'package:on_time_delivery/features/shop/controllers/product/images_controller.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    final controller = Get.put(ImagesController());
    final images = controller.getAllProductImages(product);
    return CurvedEdgeWidget(
      child: Container(
        color: dark ? OColors.darkerGrey : OColors.light,
        child: Stack(
          children: [
            SizedBox(
              height: 400,
              child: Padding(
                padding: EdgeInsets.all(OSizes.productImageRadius * 2),
                child: Center(
                  child: Obx(() {
                    final image = controller.selectedProductImage.value;
                    return GestureDetector(
                      onTap: () => controller.showEnlargeImage(image),
                      child: CachedNetworkImage(
                        imageUrl: image,
                        progressIndicatorBuilder: (_, __, downloadProgress) =>
                            CircularProgressIndicator(
                              value: downloadProgress.progress,
                              color: OColors.primary,
                            ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 30,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: images.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: OSizes.spaceBtwItems),
                  itemBuilder: (_, index) {
                    return Obx(() {
                      final imageSelected =
                          controller.selectedProductImage.value ==
                          images[index];
                      return RoundedImage(
                        width: 80,
                        backgroundColor: dark ? OColors.dark : OColors.white,
                        border: Border.all(
                          color: imageSelected
                              ? OColors.primary
                              : Colors.transparent,
                        ),
                        padding: const EdgeInsets.all(OSizes.sm),
                        imageUrl: images[index],
                        isNetworkImage: true,
                        onPressed: () => controller.selectedProductImage.value =
                            images[index],
                      );
                    });
                  },
                ),
              ),
            ),
            // AppBar Icon
            OAppBar(
              showBackArrow: true,
              actions: [FavoriteIcon(productId: product.id)],
            ),
          ],
        ),
      ),
    );
  }
}
