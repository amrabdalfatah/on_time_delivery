import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/styles/spacing_styles.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.onPressed,
  });

  final String image, title, subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: OSpacingStyle.paddingWithAppbarHeight,
          child: Column(
            children: [
              Image(
                image: AssetImage(image),
                width: OHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              // Title and SubTitle
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: OSizes.spaceBtwItems),
              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: OSizes.spaceBtwSections),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: const Text(OTexts.oContinue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
