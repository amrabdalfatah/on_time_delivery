import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:on_time_delivery/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:on_time_delivery/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:readmore/readmore.dart';

import 'widgets/rating_share_widget.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAddToCartWidget(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image Slider
            ProductImageSlider(),

            /// Product Details
            Padding(
              padding: const EdgeInsets.only(
                right: OSizes.defaultSpace,
                left: OSizes.defaultSpace,
                bottom: OSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// Rating & Share Button
                  RatingAndShare(),

                  /// Price, Title, Stack & Brand
                  ProductMetaData(),
                  const SizedBox(height: OSizes.spaceBtwSections),

                  /// Checkout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Checkout'),
                    ),
                  ),
                  const SizedBox(height: OSizes.spaceBtwSections),

                  /// Description
                  const SectionHeading(
                    text: 'Description',
                    showActionButton: false,
                  ),
                  const SizedBox(height: OSizes.spaceBtwItems),
                  ReadMoreText(
                    'This is a product description for blue nike sleeve less vest. There are more things that can be added but i am not free today, i am very busy. if you can added it i will be happy. after all of that it will be come from backend',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: '  Show more',
                    trimExpandedText: '  Less',
                    moreStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: OSizes.spaceBtwItems),

                  /// Reviews
                  const Divider(),
                  const SizedBox(height: OSizes.spaceBtwItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SectionHeading(
                        text: 'Reviews(199)',
                        showActionButton: false,
                      ),
                      IconButton(
                        onPressed: () {
                          Get.to(() => const ProductReviewsScreen());
                        },
                        icon: const Icon(Iconsax.arrow_right_3, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: OSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
