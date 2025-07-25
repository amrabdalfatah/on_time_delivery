import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:on_time_delivery/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:on_time_delivery/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:on_time_delivery/common/widgets/products/cart/coupon_widget.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/features/personalization/screens/address/address.dart';
import 'package:on_time_delivery/features/personalization/screens/profile/profile.dart';
import 'package:on_time_delivery/features/shop/screens/cart/cart.dart';
import 'package:on_time_delivery/features/shop/screens/coupons/coupon_screen.dart';
import 'package:on_time_delivery/features/shop/screens/order/order.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            PrimaryHeaderContainer(
              child: Column(
                children: [
                  OAppBar(
                    title: Text(
                      'Account',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: OColors.white),
                    ),
                  ),
                  UserProfileTile(
                    onPressed: () => Get.to(() => const ProfileScreen()),
                  ),
                  SizedBox(height: Dimensions.height30),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Dimensions.height20),
              child: Column(
                children: [
                  SectionHeading(
                    text: 'Account Settings',
                    showActionButton: false,
                  ),
                  SizedBox(height: Dimensions.height15),
                  SettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: 'My Addresses',
                    subTitle: 'Set shopping delivery address',
                    onTap: () {
                      Get.to(() => const UserAddressScreen());
                    },
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: 'My Cart',
                    subTitle: 'Add, remove products and move to checkout',
                    onTap: () {
                      Get.to(() => CartScreen());
                    },
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: 'My Orders',
                    subTitle: 'In-progress and Complete Orders',
                    onTap: () {
                      Get.to(() => OrderScreen());
                    },
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bank,
                    title: 'Bank Account',
                    subTitle: 'Withdraw balance to registered bank account',
                    onTap: () {},
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.discount_shape,
                    title: 'My Coupons',
                    subTitle: 'List of all the discounted coupons',
                    onTap: () => Get.to(() => CouponScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.notification,
                    title: 'Notifications',
                    subTitle: 'Set any kind of notification message',
                    onTap: () {},
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.security_card,
                    title: 'Account Privacy',
                    subTitle: 'Manage data usage and connected accounts',
                    onTap: () {},
                  ),
                  SizedBox(height: Dimensions.height30),
                  SectionHeading(text: 'App Settings', showActionButton: false),
                  SizedBox(height: Dimensions.height15),
                  SettingsMenuTile(
                    icon: Iconsax.document_upload,
                    title: 'Load Data',
                    subTitle: 'Upload Data to your database',
                    onTap: () {},
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.location,
                    title: 'Geolocation',
                    subTitle: 'Set recommendation based on location',
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.security_user,
                    title: 'Safe Mode',
                    subTitle: 'Search result is safe for all ages',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.image,
                    title: 'HD Image Quality',
                    subTitle: 'Set image quality to be seen',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SizedBox(height: Dimensions.height30),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        try {
                          await AuthenticationRepository.instance.logout();
                        } catch (e) {
                          OLoaders.errorSnackBar(
                            title: 'Oh Snap!',
                            message: e.toString(),
                          );
                        }
                      },
                      child: const Text('Logout'),
                    ),
                  ),
                  SizedBox(height: Dimensions.height64),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
