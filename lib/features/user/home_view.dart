import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/features/user/favorite_page.dart';
import 'package:on_time_delivery/features/user/help_page.dart';
import 'package:on_time_delivery/features/user/home_page.dart';
import 'package:on_time_delivery/features/user/menu_page.dart';
import 'package:on_time_delivery/features/user/order_page.dart';
import 'package:on_time_delivery/features/user/widgets/action_icon.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int index = 0;

  List<Widget> pages = const [
    HomePage(),
    MenuPage(),
    FavoritePage(),
    OrderPage(),
    HelpPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        title: Container(
          height: Dimensions.height45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              Dimensions.radius20,
            ),
            color: Colors.white,
          ),
          padding: EdgeInsets.only(
            left: Dimensions.width15,
            right: Dimensions.width4,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Search',
                  style: TextStyle(
                    fontSize: Dimensions.font14,
                    color: Colors.grey,
                  ),
                ),
              ),
              Container(
                height: Dimensions.height30,
                width: Dimensions.height30,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondaryColor,
                ),
                child: Icon(
                  FontAwesomeIcons.sliders,
                  color: Colors.white,
                  size: Dimensions.iconSize18,
                ),
              ),
            ],
          ),
        ),
        actions: [
          ActionIcon(
            icon: Icons.shopping_cart_outlined,
            onPressed: () {},
          ),
          ActionIcon(
            icon: FontAwesomeIcons.bell,
            onPressed: () {},
          ),
          ActionIcon(
            icon: FontAwesomeIcons.user,
            onPressed: () {
              // Get.to(() => const UserPage());
            },
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(Dimensions.radius30),
            topLeft: Radius.circular(Dimensions.radius30),
          ),
          color: Colors.white,
        ),
        padding: EdgeInsets.only(
          top: Dimensions.height20,
          left: Dimensions.width15,
          right: Dimensions.width15,
        ),
        child: pages[index],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (val) {
          setState(() {
            index = val;
          });
        },
        backgroundColor: AppColors.mainColor,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: Dimensions.iconSize24,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.house,
              color: index != 0 ? Colors.white38 : Colors.white,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.fastfood_outlined,
              color: index != 1 ? Colors.white38 : Colors.white,
            ),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite_border,
              color: index != 2 ? Colors.white38 : Colors.white,
            ),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.list,
              color: index != 3 ? Colors.white38 : Colors.white,
            ),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.headset,
              color: index != 4 ? Colors.white38 : Colors.white,
            ),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}
