import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/images.dart';

import 'show_order_complete.dart';

class CompleteOrder extends StatelessWidget {
  const CompleteOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ShowOrderComplete(
          imageOrder: Images.logoBg,
          orderName: 'Strawberry',
          dateArrived: '29 Nov, 01:20 pm',
          leaveReview: () {},
          orderAgain: () {},
          priceOrder: 20.00,
          numberItems: 2,
        ),
        ShowOrderComplete(
          imageOrder: Images.logoBg,
          orderName: 'Strawberry',
          dateArrived: '29 Nov, 01:20 pm',
          leaveReview: () {},
          orderAgain: () {},
          priceOrder: 20.00,
          numberItems: 2,
        ),
      ],
    );
  }
}
