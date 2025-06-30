import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';
import 'package:on_time_delivery/core/widgets/main_button.dart';
import 'package:on_time_delivery/features/user/widgets/show_data_field.dart';

class AddNewAddressPage extends StatelessWidget {
  const AddNewAddressPage({super.key});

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
          text: 'Add New Address',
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
            Icon(
              FontAwesomeIcons.house,
              size: Dimensions.height100,
              color: AppColors.secondaryColor,
            ),
            SizedBox(
              height: Dimensions.height30,
            ),
            ShowDataField(
              title: 'Name',
              value: 'Amr House',
            ),
            SizedBox(
              height: Dimensions.height30,
            ),
            ShowDataField(
              title: 'Address',
              value: '778 Loctus View Drive Oakland, CA',
            ),
            SizedBox(
              height: Dimensions.height100,
            ),
            MainButton(
              text: 'Apply',
              pressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
