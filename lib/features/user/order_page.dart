import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/widgets/waiting_new_version.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int selectStateOrder = 0;

  @override
  void initState() {
    super.initState();
    selectStateOrder = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        WaitingNewVersion(),
      ],
    );
    // return Column(
    //   children: [
    //     Row(
    //       children: [
    //         ElevatedButton(
    //           onPressed: () {
    //             setState(() {
    //               selectStateOrder = 0;
    //             });
    //           },
    //           style: ButtonStyle(
    //             backgroundColor: selectStateOrder == 0
    //                 ? const WidgetStatePropertyAll(
    //                     AppColors.mainColor,
    //                   )
    //                 : null,
    //           ),
    //           child: Text(
    //             'Active',
    //             style: TextStyle(
    //               fontSize: Dimensions.font14,
    //               color: selectStateOrder == 0 ? Colors.white : null,
    //             ),
    //           ),
    //         ),
    //         SizedBox(
    //           width: Dimensions.width10,
    //         ),
    //         Expanded(
    //           child: ElevatedButton(
    //             onPressed: () {
    //               setState(() {
    //                 selectStateOrder = 1;
    //               });
    //             },
    //             style: ButtonStyle(
    //               backgroundColor: selectStateOrder == 1
    //                   ? const WidgetStatePropertyAll(
    //                       AppColors.mainColor,
    //                     )
    //                   : null,
    //             ),
    //             child: Text(
    //               'Completed',
    //               style: TextStyle(
    //                 fontSize: Dimensions.font12,
    //                 color: selectStateOrder == 1 ? Colors.white : null,
    //               ),
    //             ),
    //           ),
    //         ),
    //         SizedBox(
    //           width: Dimensions.width10,
    //         ),
    //         Expanded(
    //           child: ElevatedButton(
    //             onPressed: () {
    //               setState(() {
    //                 selectStateOrder = 2;
    //               });
    //             },
    //             style: ButtonStyle(
    //               backgroundColor: selectStateOrder == 2
    //                   ? const WidgetStatePropertyAll(
    //                       AppColors.mainColor,
    //                     )
    //                   : null,
    //             ),
    //             child: Text(
    //               'Cancelled',
    //               style: TextStyle(
    //                 fontSize: Dimensions.font12,
    //                 color: selectStateOrder == 2 ? Colors.white : null,
    //               ),
    //             ),
    //           ),
    //         ),
    //       ],
    //     ),
    //     Divider(
    //       height: Dimensions.height20,
    //       color: AppColors.mainColor,
    //       // indent: Dimensions.width20,
    //       // endIndent: Dimensions.width20,
    //     ),
    //     Expanded(
    //       child: selectStateOrder == 0
    //           ? ActiveOrder()
    //           : selectStateOrder == 1
    //               ? CompleteOrder()
    //               : CancelledOrder(),
    //     ),
    //   ],
    // );
  }
}
