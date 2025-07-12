import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class ImagesController extends GetxController {
  static ImagesController get instance => Get.find();

  /// Variables
  RxString selectedProductImage = ''.obs;

  /// Get All Images from Product
  List<String> getAllProductImages(ProductModel product) {
    // use set to not duplicate images
    Set<String> images = {};
    // load thumbnail image
    images.add(product.thumbnail);
    // assign thumbnail as selected image
    selectedProductImage.value = product.thumbnail;
    // get all images from the product model
    if (product.images != null) {
      images.addAll(product.images!);
    }

    return images.toList();
  }

  /// Show Image Popup
  void showEnlargeImage(String image) {
    Get.to(
      fullscreenDialog: true,
      () => Dialog.fullscreen(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: OSizes.defaultSpace * 2,
                horizontal: OSizes.defaultSpace,
              ),
              child: CachedNetworkImage(imageUrl: image),
            ),
            const SizedBox(height: OSizes.spaceBtwSections),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: 150,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Close'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
