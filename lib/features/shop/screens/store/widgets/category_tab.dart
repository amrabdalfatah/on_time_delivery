import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_show_case.dart';
import 'package:on_time_delivery/common/widgets/layouts/grid_layout.dart';
import 'package:on_time_delivery/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:on_time_delivery/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/controllers/category_controller.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/features/shop/screens/all_products/all_products.dart';
import 'package:on_time_delivery/features/shop/screens/store/widgets/category_brands.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/cloud_helper_functions.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              /// Brands
              CategoryBrands(category: category),
              const SizedBox(height: OSizes.spaceBtwItems),

              /// Products
              FutureBuilder(
                future: controller.getCategoryProducts(categoryId: category.id),
                builder: (context, snapshot) {
                  final response = CloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot,
                    loader: const VerticalProductShimmer(),
                  );
                  if (response != null) return response;

                  final products = snapshot.data!;
                  return Column(
                    children: [
                      SectionHeading(
                        text: 'You might like',
                        buttonClicked: () => Get.to(
                          () => AllProductsScreen(
                            title: category.name,
                            futureMethod: controller.getCategoryProducts(
                              categoryId: category.id,
                              limit: -1,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: OSizes.spaceBtwItems),
                      GridLayout(
                        itemCount: products.length,
                        itemBuilder: (_, index) {
                          final product = products[index];
                          return ProductCardVertical(product: product);
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
