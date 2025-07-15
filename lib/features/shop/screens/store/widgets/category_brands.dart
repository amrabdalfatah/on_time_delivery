import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_show_case.dart';
import 'package:on_time_delivery/common/widgets/shimmers/boxes_shimmer.dart';
import 'package:on_time_delivery/common/widgets/shimmers/list_tile_shimmer.dart';
import 'package:on_time_delivery/features/shop/controllers/brand_controller.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/cloud_helper_functions.dart';

class CategoryBrands extends StatelessWidget {
  const CategoryBrands({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return FutureBuilder(
      future: controller.getBrandsForCategory(category.id),
      builder: (context, snapshot) {
        const loader = Column(
          children: [
            ListTileShimmer(),
            SizedBox(height: OSizes.spaceBtwItems),
            BoxesShimmer(),
            SizedBox(height: OSizes.spaceBtwItems),
          ],
        );
        final widget = CloudHelperFunctions.checkMultiRecordState(
          snapshot: snapshot,
          loader: loader,
        );
        if (widget != null) {
          return widget;
        }

        final brands = snapshot.data!;
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: brands.length,
          itemBuilder: (_, index) {
            final brand = brands[index];
            return FutureBuilder(
              future: controller.getBrandProducts(brandId: brand.id, limit: 3),
              builder: (context, aSnapshot) {
                final widget = CloudHelperFunctions.checkMultiRecordState(
                  snapshot: aSnapshot,
                  loader: loader,
                );
                if (widget != null) {
                  return widget;
                }
                final products = aSnapshot.data!;
                return BrandShowcase(
                  brand: brand,
                  images: products.map((pro) => pro.thumbnail).toList(),
                );
              },
            );
          },
        );
      },
    );
  }
}
