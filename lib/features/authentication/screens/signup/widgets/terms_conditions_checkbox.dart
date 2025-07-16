import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/features/authentication/controllers/signup/signup_controller.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/constants/texts.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class TermsAndConditionCheckBox extends StatelessWidget {
  const TermsAndConditionCheckBox({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance;
    final dark = OHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        SizedBox(
          width: Dimensions.height20,
          height: Dimensions.height20,
          child: Obx(
            () => Checkbox(
              value: controller.privacyPolicy.value,
              onChanged: (val) => controller.privacyPolicy.value =
                  !controller.privacyPolicy.value,
            ),
          ),
        ),
        SizedBox(height: Dimensions.height15),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: OTexts.iAgreeTo,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: OTexts.privacyPolicy,
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: dark ? OColors.white : OColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: dark ? OColors.white : OColors.primary,
                ),
              ),
              TextSpan(
                text: OTexts.and,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: OTexts.termsOfUse,
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: dark ? OColors.white : OColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: dark ? OColors.white : OColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
