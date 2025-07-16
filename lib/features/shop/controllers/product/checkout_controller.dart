import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:on_time_delivery/common/widgets/texts/section_heading.dart';
import 'package:on_time_delivery/features/shop/models/payment_method_model.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => Get.find();

  final Rx<PaymentMethodModel> selectedPaymentMethod =
      PaymentMethodModel.empty().obs;

  @override
  void onInit() {
    selectedPaymentMethod.value = PaymentMethodModel(
      image: OImages.paypal,
      name: 'Paypal',
    );
    super.onInit();
  }

  Future<dynamic> selectPaymentMethod(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(Dimensions.height15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeading(
                text: 'Select Payment Method',
                showActionButton: false,
              ),
              SizedBox(height: Dimensions.height30),
              PaymentTile(
                paymentMethod: PaymentMethodModel(
                  image: OImages.paypal,
                  name: 'Paypal',
                ),
              ),
              SizedBox(height: Dimensions.height10),
              PaymentTile(
                paymentMethod: PaymentMethodModel(
                  image: OImages.masterCard,
                  name: 'Master Card',
                ),
              ),
              SizedBox(height: Dimensions.height10),
              PaymentTile(
                paymentMethod: PaymentMethodModel(
                  image: OImages.applePay,
                  name: 'Apple Pay',
                ),
              ),
              SizedBox(height: Dimensions.height10),
              PaymentTile(
                paymentMethod: PaymentMethodModel(
                  image: OImages.googlePay,
                  name: 'Google Play',
                ),
              ),
              SizedBox(height: Dimensions.height30),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentTile extends StatelessWidget {
  const PaymentTile({super.key, required this.paymentMethod});

  final PaymentMethodModel paymentMethod;

  @override
  Widget build(BuildContext context) {
    final controller = CheckoutController.instance;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      onTap: () {
        controller.selectedPaymentMethod.value = paymentMethod;
        Get.back();
      },
      leading: RoundedContainer(
        width: Dimensions.height64,
        height: Dimensions.height64,
        backgroundColor: OHelperFunctions.isDarkMode(context)
            ? OColors.light
            : OColors.white,
        padding: EdgeInsets.all(Dimensions.height15),
        child: Image(
          image: AssetImage(paymentMethod.image),
          fit: BoxFit.contain,
        ),
      ),
      title: Text(paymentMethod.name),
      trailing: const Icon(Iconsax.arrow_right_34),
    );
  }
}
