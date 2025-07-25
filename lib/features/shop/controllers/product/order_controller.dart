import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/common/widgets/success_screen/success_screen.dart';
import 'package:on_time_delivery/data/repositories/authentication/authentication_repository.dart';
import 'package:on_time_delivery/data/repositories/order/order_repository.dart';
import 'package:on_time_delivery/features/personalization/controllers/address_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/product/cart_controller.dart';
import 'package:on_time_delivery/features/shop/controllers/product/checkout_controller.dart';
import 'package:on_time_delivery/features/shop/models/order_model.dart';
import 'package:on_time_delivery/navigation_menu.dart';
import 'package:on_time_delivery/utils/constants/enums.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/popups/full_screen_loader.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  /// Variables
  final cartController = CartController.instance;
  final addressController = AddressController.instance;
  final checkoutController = CheckoutController.instance;
  final orderRepository = Get.put(OrderRepository());

  /// fetch user's order history
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders;
    } catch (e) {
      OLoaders.warningSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }

  /// Add methods for order processing
  void processOrder(double totalAmount) async {
    try {
      FullScreenLoader.openLoadingDialog(
        'Processing your order',
        OImages.appLogoPng,
      );

      final userId = AuthenticationRepository.instance.authUser!.uid;
      if (userId.isEmpty) return;

      final order = OrderModel(
        id: UniqueKey().toString(),
        userId: userId,
        status: OrderStatus.pending,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        paymentMethod: 'inArrive',
        address: addressController.selectedAddress.value,
        deliveryDate: DateTime.now(),
        items: cartController.cartItems.toList(),
      );
      await orderRepository.saveOrder(order, userId);
      cartController.clearCart();
      FullScreenLoader.stopLoading();

      Get.off(
        () => SuccessScreen(
          image: OImages.appLogo,
          title: 'Order Success!',
          subTitle: 'Your item will be shipped soon!',
          onPressed: () => Get.offAll(() => const NavigationMenu()),
        ),
      );
    } catch (e) {
      FullScreenLoader.stopLoading();
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
