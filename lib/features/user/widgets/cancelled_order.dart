import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/images.dart';
import 'package:on_time_delivery/features/user/widgets/show_order_cancel.dart';

class CancelledOrder extends StatelessWidget {
  const CancelledOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ShowOrderCancel(
          imageOrder: Images.logoBg,
          orderName: 'Strawberry',
          dateArrived: '29 Nov, 01:20 pm',
          priceOrder: 20.00,
          numberItems: 2,
        ),
      ],
    );
  }
}
