import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/personalization/controllers/address_controller.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          text: 'Shipping Address',
          buttonTitle: 'Change',
          buttonClicked: () => controller.selectAddressPopup(context),
        ),
        Obx(
          () => SizedBox(
            child: controller.selectedAddress.value.id.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.selectedAddress.value.name,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: OSizes.spaceBtwItems / 2),
                      Row(
                        children: [
                          const Icon(Icons.phone, color: Colors.grey, size: 16),
                          const SizedBox(width: OSizes.spaceBtwItems),
                          Text(
                            controller.selectedAddress.value.phoneNumber,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: OSizes.spaceBtwItems / 2),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_history,
                            color: Colors.grey,
                            size: 16,
                          ),
                          const SizedBox(width: OSizes.spaceBtwItems),
                          Expanded(
                            child: Text(
                              controller.selectedAddress.value.toString(),
                              style: Theme.of(context).textTheme.bodyMedium,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                : Text(
                    'Select Address',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
          ),
        ),
      ],
    );
  }
}
