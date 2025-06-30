import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';

class RecommendItem extends StatelessWidget {
  final String salary;
  final String image;
  final double rate;
  final bool isFavorite;
  const RecommendItem({
    super.key,
    required this.salary,
    required this.image,
    required this.rate,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: Dimensions.width180,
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
                Dimensions.radius30,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                Dimensions.radius30,
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: Dimensions.height10,
            left: Dimensions.width20,
            child: Row(
              children: [
                Container(
                  height: Dimensions.height20,
                  width: Dimensions.width45,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      Dimensions.radius15,
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$rate ',
                          style: TextStyle(
                            fontSize: Dimensions.font12,
                          ),
                        ),
                        Icon(
                          FontAwesomeIcons.solidStar,
                          size: Dimensions.font12,
                          color: Colors.orange,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: Dimensions.width10,
                ),
                Container(
                  height: Dimensions.height20,
                  width: Dimensions.width20,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Icon(
                      FontAwesomeIcons.solidHeart,
                      size: Dimensions.font12,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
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
                    topLeft: Radius.circular(Dimensions.radius15),
                    bottomLeft: Radius.circular(Dimensions.radius15),
                  )),
              child: Center(
                child: Text(
                  salary,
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
