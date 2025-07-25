import 'package:get/get.dart';
import 'package:on_time_delivery/features/personalization/controllers/address_controller.dart';
import 'package:on_time_delivery/features/personalization/controllers/user_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/product/checkout_controller.dart';
import 'package:on_time_delivery/utils/helpers/network_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NetworkManager(), fenix: true);
    Get.lazyPut(() => UserController(), fenix: true);
    Get.put(AddressController());
    Get.put(CheckoutController());
  }
}
