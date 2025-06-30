import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/utils/images.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';
import 'package:on_time_delivery/core/widgets/main_button.dart';
import 'package:on_time_delivery/features/user/widgets/show_data_field.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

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
          text: 'My Profile',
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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              height: Dimensions.height160,
              width: Dimensions.height160,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    margin: EdgeInsets.only(
                      bottom: Dimensions.height10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        Dimensions.radius20,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        Dimensions.radius20,
                      ),
                      child: Image.asset(
                        Images.logoBg,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.secondaryColor,
                      ),
                    ),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            ShowDataField(
              title: 'Full Name',
              value: 'Amr Abdalfatah',
            ),
            ShowDataField(
              title: 'Date of Birth',
              value: '15 / 02 / 1994',
            ),
            ShowDataField(
              title: 'Email',
              value: 'amr@gmail.com',
            ),
            ShowDataField(
              title: 'Phone Number',
              value: '+201016716496',
            ),
            MainButton(
              text: 'Update Profile',
              pressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
