import 'package:flutter/material.dart';
import 'package:on_time_delivery/common/widgets/appbar/appbar.dart';
import 'package:on_time_delivery/utils/constants/sizes.dart';

import 'widgets/orders_list.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OAppBar(
        showBackArrow: true,
        title: Text(
          'My Orders',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(OSizes.defaultSpace),
        child: OrderListItems(),
      ),
    );
  }
}
