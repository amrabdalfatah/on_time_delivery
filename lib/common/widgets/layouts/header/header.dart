import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/features/personalization/controllers/user_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key, this.scaffoldKey});

  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Container(
      decoration: const BoxDecoration(
        color: OColors.white,
        border: Border(bottom: BorderSide(color: OColors.grey, width: 1)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.height15,
        vertical: Dimensions.height10,
      ),
      child: AppBar(
        /// Mobile Menu
        leading: !ODeviceUtils.isDesktopScreen(context)
            ? IconButton(
                onPressed: () => scaffoldKey?.currentState?.openDrawer(),
                icon: const Icon(Iconsax.menu),
              )
            : null,

        /// Search Field
        title: ODeviceUtils.isDesktopScreen(context)
            ? SizedBox(
                width: Dimensions.width100 * 3,
                child: TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.search_normal),
                    hintText: 'Search Anything....',
                  ),
                ),
              )
            : null,
        actions: [
          /// Search Icon on mobile
          if (!ODeviceUtils.isDesktopScreen(context))
            IconButton(
              onPressed: () {},
              icon: const Icon(Iconsax.search_normal),
            ),

          /// Notification Icon
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.notification)),
          SizedBox(width: Dimensions.height10),

          /// User Data
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RoundedImage(
                imageUrl: OImages.appLogo,
                width: Dimensions.height45,
                height: Dimensions.height45,
                padding: EdgeInsets.all(2),
              ),
              SizedBox(width: Dimensions.height10),

              // Name and Email
              if (!ODeviceUtils.isMobileScreen(context))
                Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      controller.profileLoading.value
                          ? ShimmerEffect(
                              width: Dimensions.height50,
                              height: Dimensions.height15,
                            )
                          : Text(
                              controller.user.value.fullName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                      controller.profileLoading.value
                          ? ShimmerEffect(
                              width: Dimensions.height50,
                              height: Dimensions.height15,
                            )
                          : Text(
                              controller.user.value.email,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize =>
      Size.fromHeight(ODeviceUtils.getAppBarHeight() + 15);
}
