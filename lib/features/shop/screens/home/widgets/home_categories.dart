import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/image_text_widgets/vertical_image_text.dart';
import 'package:on_time_delivery/features/shop/screens/sub_category/sub_categories.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 8,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return VerticalImageText(
            image: OImages.appLogoPng,
            title: 'On Time',
            onTap: () {
              Get.to(() => SubCategoriesScreen());
            },
          );
        },
      ),
    );
  }
}
