import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/products/ratings/rating_indicator.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';
import 'package:readmore/readmore.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = OHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage(OImages.appLogo),
                ),
                const SizedBox(width: OSizes.spaceBtwItems),
                Text(
                  'Amr Abdalfatah',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 2),

        /// Review
        Row(
          children: [
            ORatingBarIndicator(rating: 4),
            const SizedBox(width: OSizes.spaceBtwItems),
            Text(
              '01 Nov, 2024',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 2),
        ReadMoreText(
          'The user interface of the app is quite intvitive. I was able to navigate and make purchases seamlessly. Great job!',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText: '  show less',
          trimCollapsedText: '  show more',
          moreStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: OColors.primary,
          ),
          lessStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: OColors.primary,
          ),
        ),
        const SizedBox(height: OSizes.spaceBtwItems / 2),

        /// Company Review
        RoundedContainer(
          backgroundColor: dark ? OColors.darkerGrey : OColors.grey,
          padding: const EdgeInsets.all(OSizes.md),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'On Time',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '02 Nov, 2024',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: OSizes.spaceBtwItems / 2),
              ReadMoreText(
                'The user interface of the app is quite intvitive. I was able to navigate and make purchases seamlessly. Great job!',
                trimLines: 2,
                trimMode: TrimMode.Line,
                trimExpandedText: '  show less',
                trimCollapsedText: '  show more',
                moreStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: OColors.primary,
                ),
                lessStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: OColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: OSizes.spaceBtwSections),
      ],
    );
  }
}
