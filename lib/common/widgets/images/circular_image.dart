import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/shimmers/shimmer.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/dimensions.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';
import 'package:on_time_delivery/utils/helpers/helper_functions.dart';

class CircularImage extends StatelessWidget {
  const CircularImage({
    super.key,
    this.width,
    this.height,
    this.overlayColor,
    this.backgroundColor,
    required this.image,
    this.fit = BoxFit.cover,
    this.padding,
    this.isNetworkImage = false,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double? width, height, padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? Dimensions.height50,
      height: height ?? Dimensions.height50,
      padding: EdgeInsets.all(Dimensions.height10),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (OHelperFunctions.isDarkMode(context)
                ? OColors.black
                : OColors.white),
        borderRadius: BorderRadius.circular(Dimensions.height100),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.height100),
        child: Center(
          child: isNetworkImage
              ? CachedNetworkImage(
                  fit: fit,
                  color: overlayColor,
                  imageUrl: image,
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      ShimmerEffect(
                        width: Dimensions.height50,
                        height: Dimensions.height50,
                        radius: Dimensions.height50,
                      ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                )
              : Image(fit: fit, image: AssetImage(image), color: overlayColor),
        ),
      ),
    );
  }
}
