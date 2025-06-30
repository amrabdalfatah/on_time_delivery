import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/images.dart';

import 'show_order_active.dart';

class ActiveOrder extends StatelessWidget {
  const ActiveOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ShowOrderActive(
          imageOrder: Images.logoBg,
          orderName: 'Strawberry',
          dateArrived: '29 Nov, 01:20 pm',
          cancelOrder: () {},
          trackDriver: () {},
          priceOrder: 20.00,
          numberItems: 2,
        ),
        ShowOrderActive(
          imageOrder: Images.logoBg,
          orderName: 'Strawberry',
          dateArrived: '29 Nov, 01:20 pm',
          cancelOrder: () {},
          trackDriver: () {},
          priceOrder: 20.00,
          numberItems: 2,
        ),
      ],
    );
  }
}
