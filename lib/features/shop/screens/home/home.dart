import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:on_time_delivery/common/widgets/layouts/grid_layout.dart';
import 'package:on_time_delivery/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:on_time_delivery/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/controllers/product/product_controller.dart';
import 'package:on_time_delivery/features/shop/screens/all_products/all_products.dart';
import 'package:on_time_delivery/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:on_time_delivery/features/shop/screens/home/widgets/home_categories.dart';
import 'package:on_time_delivery/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            const PrimaryHeaderContainer(
              child: Column(
                children: [
                  // Appbar
                  HomeAppBar(),
                  SizedBox(height: OSizes.spaceBtwSections),

                  /// Searchbar
                  // SearchContainer(text: "Search in Store"),
                  // SizedBox(height: OSizes.spaceBtwSections),

                  // Categories
                  Padding(
                    padding: EdgeInsets.only(left: OSizes.defaultSpace),
                    child: Column(
                      children: [
                        SectionHeading(
                          text: 'Popular Categories',
                          showActionButton: false,
                          textColor: OColors.white,
                        ),
                        SizedBox(height: OSizes.spaceBtwItems),
                        HomeCategories(),
                      ],
                    ),
                  ),
                  SizedBox(height: OSizes.spaceBtwSections),
                ],
              ),
            ),

            /// Body
            Padding(
              padding: const EdgeInsets.all(OSizes.defaultSpace),
              child: Column(
                children: [
                  /// Promo Slider
                  // PromoSlider(),
                  // const SizedBox(height: OSizes.spaceBtwSections),

                  /// Heading
                  SectionHeading(
                    text: 'Popular Products',
                    buttonClicked: () {
                      Get.to(
                        () => AllProductsScreen(
                          title: 'Popular Products',
                          futureMethod: controller.fetchAllFeaturedProducts(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: OSizes.spaceBtwItems),

                  /// Popular Products
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const VerticalProductShimmer();
                    }

                    if (controller.featuredProducts.isEmpty) {
                      return Center(
                        child: Text(
                          'No Data Found!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    }
                    return GridLayout(
                      itemCount: controller.featuredProducts.length,
                      itemBuilder: (_, index) => ProductCardVertical(
                        product: controller.featuredProducts[index],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
