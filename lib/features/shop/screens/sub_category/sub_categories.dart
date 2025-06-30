import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/products/product_cards/product_card_horizontal.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const OAppBar(title: Text('Sports'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              /// Banner
              const RoundedImage(
                imageUrl: OImages.appLogo,
                width: double.infinity,
                applyImageRadius: true,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              /// Sub-Categories
              Column(
                children: [
                  /// Heading
                  SectionHeading(
                    text: 'Sports Shirts',
                    buttonClicked: () {},
                  ),
                  const SizedBox(height: OSizes.spaceBtwItems / 2),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                        itemCount: 4,
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => SizedBox(
                              width: OSizes.spaceBtwItems,
                            ),
                        itemBuilder: (context, index) {
                          return ProductCardHorizontal();
                        }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
