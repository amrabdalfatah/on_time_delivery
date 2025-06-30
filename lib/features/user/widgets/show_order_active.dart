import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';

class ShowOrderActive extends StatelessWidget {
  final String imageOrder;
  final String orderName;
  final String dateArrived;
  final VoidCallback cancelOrder;
  final VoidCallback trackDriver;
  final double priceOrder;
  final int numberItems;
  const ShowOrderActive({
    super.key,
    required this.imageOrder,
    required this.orderName,
    required this.dateArrived,
    required this.cancelOrder,
    required this.trackDriver,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadingText(
                    text: orderName,
                    size: Dimensions.font14,
                  ),
                  Text(
                    dateArrived,
                    style: TextStyle(
                      fontSize: Dimensions.font12,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: cancelOrder,
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.mainColor,
                      ),
                      foregroundColor: WidgetStatePropertyAll(
                        Colors.white,
                      ),
                    ),
                    child: Text(
                      'Cancel Order',
                      style: TextStyle(
                        fontSize: Dimensions.font12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                HeadingText(
                  text: '\$$priceOrder',
                  size: Dimensions.font14,
                  color: AppColors.mainColor,
                ),
                Text(
                  '$numberItems items',
                ),
                ElevatedButton(
                  onPressed: trackDriver,
                  child: Text(
                    'Track Driver',
                    style: TextStyle(
                      fontSize: Dimensions.font12,
                    ),
                  ),
                ),
              ],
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
