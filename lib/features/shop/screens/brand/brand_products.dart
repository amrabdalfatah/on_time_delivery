import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/brands/brand_card.dart';
import 'package:on_time_delivery/common/widgets/products/sortable/sortable_products.dart';
import 'package:on_time_delivery/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:on_time_delivery/features/shop/controllers/brand_controller.dart';
import 'package:on_time_delivery/features/shop/models/brand_model.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/cloud_helper_functions.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key, required this.brand});

  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return Scaffold(
      appBar: OAppBar(title: Text(brand.name)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(OSizes.defaultSpace),
          child: Column(
            children: [
              /// Brand Detail
              BrandCard(showBorder: true, brand: brand),
              const SizedBox(height: OSizes.spaceBtwSections),

              FutureBuilder(
                future: controller.getBrandProducts(brandId: brand.id),
                builder: (context, snapshot) {
                  const loader = VerticalProductShimmer();
                  final widget = CloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot,
                    loader: loader,
                  );
                  if (widget != null) {
                    return widget;
                  }

                  final brandProducts = snapshot.data!;
                  return SortableProducts(products: brandProducts);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
