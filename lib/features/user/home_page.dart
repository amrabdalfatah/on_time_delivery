import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/widgets/waiting_new_version.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        WaitingNewVersion(),
      ],
    );
    // return Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.symmetric(
    //         vertical: Dimensions.height10,
    //       ),
    //       child: SizedBox(
    //         height: Dimensions.height64,
    //         width: double.infinity,
    //         child: ListView(
    //           scrollDirection: Axis.horizontal,
    //           children: [
    //             CategoryItem(
    //               icon: Icons.add,
    //               text: 'Snacks',
    //             ),
    //             CategoryItem(
    //               icon: Icons.add,
    //               text: 'Meal',
    //             ),
    //             CategoryItem(
    //               icon: Icons.add,
    //               text: 'Vegan',
    //             ),
    //             CategoryItem(
    //               icon: Icons.add,
    //               text: 'Dessert',
    //             ),
    //             CategoryItem(
    //               icon: Icons.add,
    //               text: 'Drinks',
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //     const Divider(
    //       height: 2,
    //       color: AppColors.secondaryColor,
    //     ),
    //     Row(
    //       children: [
    //         Expanded(
    //           child: HeadingText(
    //             text: 'Best Seller',
    //             size: Dimensions.font16,
    //           ),
    //         ),
    //         ClickText(
    //           onPress: () {},
    //           text: 'View All >',
    //         ),
    //       ],
    //     ),
    //     SizedBox(
    //       height: Dimensions.heightAppBar,
    //       width: double.infinity,
    //       child: ListView(
    //         scrollDirection: Axis.horizontal,
    //         children: [
    //           BestSellerItem(
    //             text: '\$103.0',
    //             image: Images.logoBg,
    //           ),
    //           BestSellerItem(
    //             text: '\$50.0',
    //             image: Images.logoBg,
    //           ),
    //           BestSellerItem(
    //             text: '\$12.99',
    //             image: Images.logoBg,
    //           ),
    //           BestSellerItem(
    //             text: '\$8.20',
    //             image: Images.logoBg,
    //           ),
    //         ],
    //       ),
    //     ),
    //     Padding(
    //       padding: EdgeInsets.symmetric(
    //         vertical: Dimensions.height10,
    //       ),
    //       child: SizedBox(
    //         height: Dimensions.heightAppBar,
    //         width: double.infinity,
    //         child: DecoratedBox(
    //           decoration: BoxDecoration(
    //             color: Colors.green,
    //             borderRadius: BorderRadius.circular(
    //               Dimensions.radius20,
    //             ),
    //           ),
    //           child: const Center(
    //             child: Text(
    //               'ADS for Business',
    //             ),
    //           ),
    //         ),
    //       ),
    //     ),
    //     HeadingText(
    //       text: 'Recommend',
    //       size: Dimensions.font16,
    //     ),
    //     Padding(
    //       padding: EdgeInsets.symmetric(
    //         vertical: Dimensions.height10,
    //       ),
    //       child: SizedBox(
    //         height: Dimensions.height160,
    //         width: double.infinity,
    //         child: ListView(
    //           scrollDirection: Axis.horizontal,
    //           children: [
    //             RecommendItem(
    //               salary: '\$10.0',
    //               image: Images.logoBg,
    //               rate: 5.0,
    //               isFavorite: true,
    //             ),
    //             RecommendItem(
    //               salary: '\$25.0',
    //               image: Images.logoBg,
    //               rate: 5.0,
    //               isFavorite: true,
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
