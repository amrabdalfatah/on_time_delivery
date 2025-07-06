import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/features/shop/models/banner_model.dart';
import 'package:on_time_delivery/utils/exceptions/firebase_exceptions.dart';
import 'package:on_time_delivery/utils/exceptions/format_exceptions.dart';
import 'package:on_time_delivery/utils/exceptions/platform_exceptions.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// Get all order related to current user
  Future<List<BannerModel>> fetchBanners() async {
    try {
      // query
      final result = await _db
          .collection('Banners')
          .where('Active', isEqualTo: true)
          .get();
      return result.docs.map((doc) => BannerModel.fromSnapshot(doc)).toList();
    } on FirebaseException catch (e) {
      throw OFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw OFormatException();
    } on PlatformException catch (e) {
      throw OPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching banners.';
    }
  }

  /// upload banners to the cloud firebase
}
