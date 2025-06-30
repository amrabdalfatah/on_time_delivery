import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class OrderListItems extends StatelessWidget {
  const OrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 6,
      separatorBuilder: (_, __) => SizedBox(height: OSizes.spaceBtwItems),
      itemBuilder: (_, index) {
        return RoundedContainer(
          showBorder: true,
          padding: const EdgeInsets.all(OSizes.md),
          backgroundColor: dark ? OColors.dark : OColors.light,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Row 1
              Row(
                children: [
                  /// Icon
                  Icon(Iconsax.ship),
                  SizedBox(width: OSizes.spaceBtwItems / 2),

                  /// Status & Date
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Processing',
                          style: Theme.of(context).textTheme.bodyLarge!.apply(
                                color: OColors.primary,
                                fontWeightDelta: 1,
                              ),
                        ),
                        Text(
                          '07 Nov, 2024',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  ),

                  /// Icon
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Iconsax.arrow_right_34,
                      size: OSizes.iconSm,
                    ),
                  ),
                ],
              ),
              SizedBox(height: OSizes.spaceBtwItems),

              /// Row 2
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        /// Icon
                        Icon(Iconsax.tag),
                        SizedBox(width: OSizes.spaceBtwItems / 2),

                        /// Status & Date
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Order',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              Text(
                                '[#256f2]',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        /// Icon
                        Icon(Iconsax.calendar),
                        SizedBox(width: OSizes.spaceBtwItems / 2),

                        /// Status & Date
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shipping Date',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              Text(
                                '03 Feb, 2024',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
