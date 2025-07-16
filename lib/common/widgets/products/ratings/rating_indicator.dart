import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';

class ORatingBarIndicator extends StatelessWidget {
  const ORatingBarIndicator({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rating,
      itemSize: Dimensions.height15,
      unratedColor: OColors.grey,
      itemBuilder: (_, __) => Icon(Iconsax.star1, color: OColors.primary),
    );
  }
}
