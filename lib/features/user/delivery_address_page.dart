import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';
import 'package:on_time_delivery/core/widgets/main_button.dart';
import 'package:on_time_delivery/features/user/add_new_address_page.dart';
import 'package:on_time_delivery/features/user/widgets/show_delivery_address.dart';

class DeliveryAddressPage extends StatelessWidget {
  const DeliveryAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
        title: HeadingText(
          text: 'Delivery Address',
          size: Dimensions.font32,
          color: Colors.white,
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(Dimensions.radius30),
            topLeft: Radius.circular(Dimensions.radius30),
          ),
          color: Colors.white,
        ),
        padding: EdgeInsets.only(
          top: Dimensions.height20,
          left: Dimensions.width20,
          right: Dimensions.width20,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Divider(
              height: Dimensions.height20,
              color: AppColors.secondaryColor,
            ),
            const ShowDeliveryAddress(
              title: 'Home',
              address: '778 Loctus View Drive Oakland, CA',
            ),
            MainButton(
              text: 'Add New Address',
              pressed: () {
                Get.to(() => AddNewAddressPage());
              },
            ),
          ],
        ),
      ),
    );
  }
}
