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
import 'package:on_time_delivery/routes/routes_middleware.dart';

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

    /// Admin Routes
    // GetPage(
    //   name: ORoutes.login,
    //   page: () => const AdminLoginScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.dashboard,
    //   page: () => const DashboardScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.dashboard,
    //   page: () => const DashboardScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.dashboard,
    //   page: () => const DashboardScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.media,
    //   page: () => const MediaScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    //
    // GetPage(
    //   name: ORoutes.banners,
    //   page: () => const BannersScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.createBanner,
    //   page: () => const CreateBannerScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.editBanner,
    //   page: () => const EditBannerScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    //
    // GetPage(
    //   name: ORoutes.products,
    //   page: () => const ProductsScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.createProduct,
    //   page: () => const CreateProductScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.editProduct,
    //   page: () => const EditProductScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    //
    // GetPage(
    //   name: ORoutes.categories,
    //   page: () => const CategoriesScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.createCategory,
    //   page: () => const CreateCategoryScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.editCategory,
    //   page: () => const EditCategoryScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    //
    // GetPage(
    //   name: ORoutes.brands,
    //   page: () => const BrandsScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.createBrand,
    //   page: () => const CreateBrandScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.editBrand,
    //   page: () => const EditBrandScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    //
    // GetPage(
    //   name: ORoutes.customers,
    //   page: () => const CustomersScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
    // GetPage(
    //   name: ORoutes.customerDetails,
    //   page: () => const CustomerDetailsScreen(),
    //   middlewares: [ORouteMiddleware()],
    // ),
  ];
}
