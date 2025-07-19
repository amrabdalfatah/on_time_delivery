import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/categories/category_repository.dart';
import 'package:on_time_delivery/data/repositories/product/product_repository.dart';
import 'package:on_time_delivery/dummy_data.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/utils/popups/loaders.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  final isLoading = false.obs;
  final _categoryRepository = Get.put(CategoryRepository());
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  /// Load Category data
  Future<void> fetchCategories() async {
    try {
      // show loader while loading categories
      isLoading.value = true;
      // fetch categories from data source
      // await _categoryRepository.uploadDummyDataProduct(DummyData.products);
      final categories = await _categoryRepository.getAllCategories();
      // update the categories list
      // allCategories.value = [];
      allCategories.assignAll(categories);
      // filter featured categories
      // featuredCategories.value = [];
      featuredCategories.assignAll(
        categories
            .where(
              (category) => category.isFeatured && category.parentId.isEmpty,
            )
            .toList(),
      );
    } catch (e) {
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      // remove loader
      isLoading.value = false;
    }
  }

  /// Load selected category data
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final subCategories = await _categoryRepository.getSubCategories(
        categoryId,
      );
      return subCategories;
    } catch (e) {
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }

  /// get category or sub category products
  Future<List<ProductModel>> getCategoryProducts({
    required String categoryId,
    int limit = 4,
  }) async {
    try {
      final products = await ProductRepository.instance.getProductsForCategory(
        categoryId: categoryId,
        limit: limit,
      );
      return products;
    } catch (e) {
      OLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }
}
