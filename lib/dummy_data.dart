import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/routes/routes.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';

import 'features/shop/models/banner_model.dart';

class DummyData {
  static final List<BannerModel> banners = [
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.order,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.cart,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.favorites,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.search,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.settings,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.userAddress,
      active: true,
    ),
    BannerModel(
      imageUrl: OImages.appLogoPng,
      targetScreen: ORoutes.checkout,
      active: true,
    ),
  ];
  // static final CartModel cart = CartModel();
  // static final List<OrderModel> orders = [];
  static final List<CategoryModel> categories = [
    CategoryModel(
      id: '1',
      name: 'Restaurant',
      image: 'assets/images/categories/res.png',
      isFeatured: true,
    ),
    CategoryModel(
      id: '2',
      name: 'Super Market',
      image: 'assets/images/categories/superm.png',
      isFeatured: true,
    ),
    CategoryModel(
      id: '3',
      name: 'Pharmacy',
      image: 'assets/images/categories/pharma.png',
      isFeatured: true,
    ),
    CategoryModel(
      id: '4',
      name: 'Home\'s Food',
      image: 'assets/images/categories/byti.png',
      isFeatured: true,
    ),
  ];
}
