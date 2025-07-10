import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_show_case.dart';
import 'package:on_time_delivery/common/widgets/layouts/grid_layout.dart';
import 'package:on_time_delivery/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              BrandShowcase(
                images: [
                  OImages.appLogoPng,
                  OImages.appLogoPng,
                  OImages.appLogoPng,
                ],
              ),
              BrandShowcase(
                images: [
                  OImages.appLogoPng,
                  OImages.appLogoPng,
                  OImages.appLogoPng,
                ],
              ),
              const SizedBox(height: OSizes.spaceBtwItems),
              SectionHeading(text: 'You might like', buttonClicked: () {}),
              const SizedBox(height: OSizes.spaceBtwItems),
              GridLayout(
                itemCount: 4,
                itemBuilder: (_, index) =>
                    ProductCardVertical(product: ProductModel.empty()),
              ),
              const SizedBox(height: OSizes.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}
