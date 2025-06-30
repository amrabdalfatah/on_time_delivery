import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          text: 'Shipping Address',
          buttonTitle: 'Change',
          buttonClicked: () {},
        ),
        Text('Amr Abdalfatah', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: OSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Icons.phone, color: Colors.grey, size: 16),
            const SizedBox(width: OSizes.spaceBtwItems),
            Text(
              '+201016716496',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Icons.location_history, color: Colors.grey, size: 16),
            const SizedBox(width: OSizes.spaceBtwItems),
            Expanded(
              child: Text(
                '2 Birket Elsabaa, Menofia, EG',
                style: Theme.of(context).textTheme.bodyMedium,
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
