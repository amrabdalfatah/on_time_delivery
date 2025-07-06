import 'package:get/get.dart';
import 'package:on_time_delivery/features/authentication/screens/login/login.dart';
import 'package:on_time_delivery/features/authentication/screens/onboarding/onboarding.dart';
import 'package:on_time_delivery/features/authentication/screens/password_conf/forget_password.dart';
import 'package:on_time_delivery/features/authentication/screens/signup/signup.dart';
import 'package:on_time_delivery/features/authentication/screens/signup/verify_email.dart';
import 'package:on_time_delivery/features/personalization/screens/address/address.dart';
import 'package:on_time_delivery/features/personalization/screens/profile/profile.dart';
import 'package:on_time_delivery/features/personalization/screens/settings/settings.dart';
import 'package:on_time_delivery/features/shop/screens/cart/cart.dart';
import 'package:on_time_delivery/features/shop/screens/checkout/checkout.dart';
import 'package:on_time_delivery/features/shop/screens/home/home.dart';
import 'package:on_time_delivery/features/shop/screens/order/order.dart';
import 'package:on_time_delivery/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:on_time_delivery/features/shop/screens/store/store.dart';
import 'package:on_time_delivery/features/shop/screens/wishlist/wishlist.dart';
import 'package:on_time_delivery/routes/routes.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: ORoutes.home, page: () => const HomeScreen()),
    GetPage(name: ORoutes.store, page: () => const StoreScreen()),
    GetPage(name: ORoutes.favorites, page: () => const FavoriteScreen()),
    GetPage(name: ORoutes.settings, page: () => const SettingsScreen()),
    GetPage(
      name: ORoutes.productReviews,
      page: () => const ProductReviewsScreen(),
    ),
    GetPage(name: ORoutes.order, page: () => const OrderScreen()),
    GetPage(name: ORoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: ORoutes.cart, page: () => const CartScreen()),
    GetPage(name: ORoutes.userProfile, page: () => const ProfileScreen()),
    GetPage(name: ORoutes.userAddress, page: () => const UserAddressScreen()),
    GetPage(name: ORoutes.signup, page: () => const SignupScreen()),
    GetPage(name: ORoutes.verifyEmail, page: () => const VerifyEmailScreen()),
    GetPage(name: ORoutes.signIn, page: () => const LoginScreen()),
    GetPage(
      name: ORoutes.forgetPassword,
      page: () => const ForgetPasswordScreen(),
    ),
    GetPage(name: ORoutes.onBoarding, page: () => const OnBoardingScreen()),
  ];
}
