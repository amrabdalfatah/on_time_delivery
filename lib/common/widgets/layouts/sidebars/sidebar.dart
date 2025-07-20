import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/images/circular_image.dart';
import 'package:on_time_delivery/routes/routes.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';

import 'menu/menu_item.dart';

class OSidebar extends StatelessWidget {
  const OSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const BeveledRectangleBorder(),
      child: Container(
        decoration: const BoxDecoration(
          color: OColors.white,
          border: Border(right: BorderSide(color: OColors.grey, width: 1)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Image
              CircularImage(
                image: OImages.appLogo,
                width: Dimensions.height100,
                height: Dimensions.height100,
                backgroundColor: Colors.transparent,
              ),
              SizedBox(height: Dimensions.height30),

              /// All Routes
              Padding(
                padding: EdgeInsets.all(Dimensions.height15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'MENU',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2),
                    ),

                    /// Menu Items
                    const OMenuItem(
                      route: ORoutes.dashboard,
                      icon: Iconsax.status,
                      itemName: 'Dashboard',
                    ),
                    const OMenuItem(
                      route: ORoutes.media,
                      icon: Iconsax.image,
                      itemName: 'Media',
                    ),
                    const OMenuItem(
                      route: ORoutes.banners,
                      icon: Iconsax.picture_frame,
                      itemName: 'Banners',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
