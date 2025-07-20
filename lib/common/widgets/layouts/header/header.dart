import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/images/rounded_image.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/device/device_utility.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key, this.scaffoldKey});

  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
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
                width: 400,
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
                width: 40,
                height: 40,
                padding: EdgeInsets.all(2),
              ),
              SizedBox(width: Dimensions.height10),

              // Name and Email
              if (!ODeviceUtils.isMobileScreen(context))
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amr Abdalfatah',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      'amr.abdalfatah@gmail.com',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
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
