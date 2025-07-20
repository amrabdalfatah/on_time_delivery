import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/layouts/sidebars/sidebar_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class OMenuItem extends StatelessWidget {
  const OMenuItem({
    super.key,
    required this.route,
    required this.icon,
    required this.itemName,
  });

  final String route;
  final IconData icon;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final menuController = Get.put(SidebarController());
    return InkWell(
      onTap: () => menuController.menuOnTap(route),
      onHover: (hovering) => hovering
          ? menuController.changeHoverItem(route)
          : menuController.changeHoverItem(''),
      child: Obx(
        () => Padding(
          padding: EdgeInsets.symmetric(vertical: Dimensions.width4),
          child: Container(
            decoration: BoxDecoration(
              color:
                  menuController.isHovering(route) ||
                      menuController.isActive(route)
                  ? OColors.primary
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(Dimensions.height15),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Icon
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.height15,
                    vertical: Dimensions.height10,
                  ),
                  child: menuController.isActive(route)
                      ? Icon(
                          icon,
                          size: Dimensions.height20,
                          color: OColors.white,
                        )
                      : Icon(
                          icon,
                          size: Dimensions.height20,
                          color: menuController.isHovering(route)
                              ? OColors.white
                              : OColors.darkGrey,
                        ),
                ),

                /// Text
                if (menuController.isHovering(route) ||
                    menuController.isActive(route))
                  Flexible(
                    child: Text(
                      itemName,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: OColors.white),
                    ),
                  )
                else
                  Flexible(
                    child: Text(
                      itemName,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: OColors.darkerGrey),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
