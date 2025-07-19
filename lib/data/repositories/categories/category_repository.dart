import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:on_time_delivery/features/shop/models/category_model.dart';
import 'package:on_time_delivery/features/shop/models/product_model.dart';
import 'package:on_time_delivery/firebase_storage_service.dart';
import 'package:on_time_delivery/utils/exceptions/firebase_exceptions.dart';
import 'package:on_time_delivery/utils/exceptions/platform_exceptions.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// Get all categories
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final snapshot = await _db.collection('Categories').get();
      final list = snapshot.docs
          .map((document) => CategoryModel.fromSnapshot(document))
          .toList();
      return list;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Get Sub Categories
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final snapshot = await _db
          .collection('Categories')
          .where('ParentId', isEqualTo: categoryId)
          .get();
      final list = snapshot.docs
          .map((document) => CategoryModel.fromSnapshot(document))
          .toList();
      return list;
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Upload Categories to the cloud firebase
  Future<void> uploadDummyData(List<CategoryModel> categories) async {
    try {
      final storage = Get.put(FirebaseStorageService());
      for (var category in categories) {
        final file = await storage.getImageDataFromAssets(category.image);
        final url = await storage.uploadImageData(
          'Categories',
          file,
          category.name,
        );
        category.image = url;
        await _db
            .collection('Categories')
            .doc(category.id)
            .set(category.toJson());
      }
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Future<void> uploadDummyDataProduct(List<ProductModel> products) async {
  //   try {
  //     // final storage = Get.put(FirebaseStorageService());
  //     for (var product in products) {
  //       // final file = await storage.getImageDataFromAssets(category.image);
  //       // final url = await storage.uploadImageData(
  //       //   'Categories',
  //       //   file,
  //       //   category.name,
  //       // );
  //       // category.image = url;
  //       await _db.collection('Products').doc(product.id).set(product.toJson());
  //     }
  //   } on FirebaseException catch (e) {
  //     throw OFirebaseException(e.code).message;
  //   } on PlatformException catch (e) {
  //     throw OPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'Something went wrong. Please try again';
  //   }
  // }
}
