import 'package:get/get.dart';
import 'package:on_time_delivery/data/repositories/categories/category_repository.dart';
import 'package:on_time_delivery/dummy_data.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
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
      // await _categoryRepository.uploadDummyData(DummyData.categories);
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
            .take(3)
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
  /// get category or sub category products
}
