import 'dart:convert';

import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/product/product_repository.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/local_storage/storage_utility.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class FavoritesController extends GetxController {
  static FavoritesController get instance => Get.find();

  /// variables
  final favorites = <String, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    initFavorites();
  }

  // Method to Initialize favorites by reading from storage
  void initFavorites() {
    final json = OLocalStorage.instance().readData('favorites');
    if (json != null) {
      final storedFavorites = jsonDecode(json) as Map<String, dynamic>;
      favorites.assignAll(
        storedFavorites.map((key, value) => MapEntry(key, value as bool)),
      );
    }
  }

  bool isFavorite(String productId) {
    return favorites[productId] ?? false;
  }

  void toggleFavoriteProduct(String productId) {
    if (!favorites.containsKey(productId)) {
      favorites[productId] = true;
      saveFavoritesToStorage();
      OLoaders.customToast(message: 'Product has been added to the Wishlist.');
    } else {
      OLocalStorage.instance().removeData(productId);
      favorites.remove(productId);
      saveFavoritesToStorage();
      favorites.refresh();
      OLoaders.customToast(
        message: 'Product has been removed from the Wishlist.',
      );
    }
  }

  void saveFavoritesToStorage() {
    final encodedFavorites = json.encode(favorites);
    OLocalStorage.instance().saveData('favorites', encodedFavorites);
  }

  Future<List<ProductModel>> favoriteProducts() async {
    return await ProductRepository.instance.getFavoriteProducts(
      favorites.keys.toList(),
    );
  }
}
