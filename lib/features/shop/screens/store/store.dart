import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/appbar/tabbar.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_card.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:on_time_delivery/common/widgets/layouts/grid_layout.dart';
import 'package:on_time_delivery/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:on_time_delivery/common/widgets/shimmers/brands_shimmer.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/controllers/brand_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/category_controller.dart';
import 'package:on_time_delivery/features/shop/screens/brand/all_brands.dart';
import 'package:on_time_delivery/features/shop/screens/brand/brand_products.dart';
import 'package:on_time_delivery/features/shop/screens/cart/cart.dart';
import 'package:on_time_delivery/features/shop/screens/store/widgets/category_tab.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brandController = Get.put(BrandController());
    final categories = CategoryController.instance.featuredCategories;
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: OAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            CartCounterIcon(
              onPressed: () {
                Get.to(() => const CartScreen());
              },
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: OHelperFunctions.isDarkMode(context)
                    ? OColors.black
                    : OColors.white,
                expandedHeight: 440,
                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(OSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      /// Search bar
                      const SizedBox(height: OSizes.spaceBtwItems),
                      const SearchContainer(
                        text: 'Search in Store',
                        showBorder: true,
                        showBackground: false,
                        margin: EdgeInsets.zero,
                      ),
                      const SizedBox(height: OSizes.spaceBtwSections),

                      /// Featured Brands
                      SectionHeading(
                        text: 'Featured Brands',
                        buttonClicked: () {
                          Get.to(() => const AllBrandsScreen());
                        },
                      ),
                      const SizedBox(height: OSizes.spaceBtwItems / 1.5),

                      /// Brands Grid
                      Obx(() {
                        if (brandController.isLoading.value) {
                          return const BrandsShimmer();
                        }

                        if (brandController.featuredBrands.isEmpty) {
                          return Center(
                            child: Text(
                              'No Data Found',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .apply(color: Colors.white),
                            ),
                          );
                        }

                        return GridLayout(
                          itemCount: brandController.featuredBrands.length,
                          mainAxisExtent: 80,
                          itemBuilder: (_, index) {
                            final brand = brandController.featuredBrands[index];
                            return BrandCard(
                              brand: brand,
                              showBorder: true,
                              onTap: () =>
                                  Get.to(() => BrandProducts(brand: brand)),
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),

                /// Tabs
                bottom: Tabbar(
                  tabs: categories
                      .map((category) => Tab(child: Text(category.name)))
                      .toList(),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: categories
                .map((category) => CategoryTab(category: category))
                .toList(),
          ),
        ),
      ),
    );
  }
}
