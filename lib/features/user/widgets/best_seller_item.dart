import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';

class BestSellerItem extends StatelessWidget {
  final String text;
  final String image;
  const BestSellerItem({
    super.key,
    required this.text,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: Dimensions.width90,
      padding: EdgeInsets.only(
        right: Dimensions.width10,
      ),
      child: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                Dimensions.radius20,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                Dimensions.radius20,
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: Dimensions.height20,
            right: 0,
            child: Container(
              height: Dimensions.height20,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Dimensions.height10),
                    bottomLeft: Radius.circular(Dimensions.height10),
                  )),
              child: Center(
                child: Text(
                  text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Dimensions.font12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
