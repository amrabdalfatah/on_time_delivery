import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/controllers/product/checkout_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = CheckoutController.instance;
    final dark = OHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        SectionHeading(
          text: 'Payment Method',
          showActionButton: true,
          buttonTitle: 'Coming soon',
          // buttonClicked: () {},
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 2),
        Text('When Order arrive', style: Theme.of(context).textTheme.bodyLarge),
        // Row(
        //   children: [
        //     RoundedContainer(
        //       width: 60,
        //       height: 35,
        //       backgroundColor: dark ? OColors.light : OColors.white,
        //       padding: const EdgeInsets.all(OSizes.sm),
        //       child: const Image(
        //         image: AssetImage(OImages.paypal),
        //         fit: BoxFit.contain,
        //       ),
        //     ),
        //     const SizedBox(height: OSizes.spaceBtwItems / 2),
        //     Text('Paypal', style: Theme.of(context).textTheme.bodyLarge),
        //   ],
        // ),
      ],
    );
  }
}
