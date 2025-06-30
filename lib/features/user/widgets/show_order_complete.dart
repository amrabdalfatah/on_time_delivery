import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';

class ShowOrderComplete extends StatelessWidget {
  final String imageOrder;
  final String orderName;
  final String dateArrived;
  final VoidCallback leaveReview;
  final VoidCallback orderAgain;
  final double priceOrder;
  final int numberItems;
  const ShowOrderComplete({
    super.key,
    required this.imageOrder,
    required this.orderName,
    required this.dateArrived,
    required this.leaveReview,
    required this.orderAgain,
    required this.priceOrder,
    required this.numberItems,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              height: Dimensions.heightAppBar,
              width: Dimensions.width100,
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
                  imageOrder,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              width: Dimensions.width10,
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HeadingText(
                        text: orderName,
                        size: Dimensions.font14,
                      ),
                      HeadingText(
                        text: '\$$priceOrder',
                        size: Dimensions.font14,
                        color: AppColors.mainColor,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dateArrived,
                        style: TextStyle(
                          fontSize: Dimensions.font12,
                        ),
                      ),
                      Text(
                        '$numberItems items',
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: AppColors.mainColor,
                        size: Dimensions.font16,
                      ),
                      Text(
                        ' Order delivered',
                        style: TextStyle(
                          fontSize: Dimensions.font12,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: leaveReview,
                        style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            AppColors.mainColor,
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            Colors.white,
                          ),
                        ),
                        child: Text(
                          'Leave Review',
                          style: TextStyle(
                            fontSize: Dimensions.font12,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: orderAgain,
                        child: Text(
                          'Order Again',
                          style: TextStyle(
                            fontSize: Dimensions.font12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(
          height: Dimensions.height20,
          color: AppColors.mainColor,
          // indent: Dimensions.width20,
          // endIndent: Dimensions.width20,
        ),
      ],
    );
  }
}
