import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/utils/images.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';
import 'package:on_time_delivery/core/widgets/main_list_tile_item.dart';
import 'package:on_time_delivery/features/splash/splash_view.dart';
import 'package:on_time_delivery/features/user/delivery_address_page.dart';
import 'package:on_time_delivery/features/user/payment_method_page.dart';
import 'package:on_time_delivery/features/user/profile_page.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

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
        title: Row(
          children: [
            Container(
              width: Dimensions.height50,
              height: Dimensions.height50,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                border: Border(
                  top: BorderSide(),
                  bottom: BorderSide(),
                  left: BorderSide(),
                  right: BorderSide(),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  Dimensions.height50 / 2,
                ),
                child: Image.asset(
                  Images.logo,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              width: Dimensions.width10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeadingText(
                  text: 'Amr Abdalfatah',
                  size: Dimensions.font16,
                ),
                Text(
                  'amr@gmail.com',
                  style: TextStyle(
                    fontSize: Dimensions.font12,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: Dimensions.height20,
          ),
          MainListTileItem(
            onPress: () {
              Get.to(() => UserProfilePage());
            },
            icon: Icons.person,
            text: 'My Profile',
          ),
          // const SeparateDivider(),
          // MainListTileItem(
          //   onPress: () {},
          //   icon: FontAwesomeIcons.list,
          //   text: 'My Orders',
          // ),
          const SeparateDivider(),
          MainListTileItem(
            onPress: () {
              Get.to(() => DeliveryAddressPage());
            },
            icon: Icons.location_on_outlined,
            text: 'Delivery Address',
          ),
          const SeparateDivider(),
          MainListTileItem(
            onPress: () {
              Get.to(() => PaymentMethodPage());
            },
            icon: FontAwesomeIcons.ccVisa,
            text: 'Payment Methods',
          ),
          // const SeparateDivider(),
          // MainListTileItem(
          //   onPress: () {},
          //   icon: FontAwesomeIcons.phone,
          //   text: 'Contact Us',
          // ),
          // const SeparateDivider(),
          // MainListTileItem(
          //   onPress: () {},
          //   icon: Icons.settings,
          //   text: 'Settings',
          // ),
          const SeparateDivider(),
          MainListTileItem(
            onPress: () {
              Get.offAll(() => const SplashView());
            },
            icon: FontAwesomeIcons.arrowRightFromBracket,
            text: 'Log Out',
          ),
        ],
      ),
    );
  }
}

class SeparateDivider extends StatelessWidget {
  const SeparateDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: Dimensions.height10,
      color: Colors.white,
      indent: Dimensions.width15,
      endIndent: Dimensions.width15,
    );
  }
}
