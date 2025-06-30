import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/utils/images.dart';
import 'package:on_time_delivery/features/user/home_view.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int index = 0;

  @override
  void initState() {
    super.initState();
    index = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              Image.asset(
                Images.logo,
                height: double.infinity,
                fit: BoxFit.contain,
              ),
              if (index != 2)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.width30,
                    vertical: Dimensions.height45,
                  ),
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        index = 2;
                      });
                    },
                    child: const Text(
                      'Skip >',
                      style: TextStyle(
                        color: AppColors.mainColor,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Container(
            height: Dimensions.height300,
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.width45,
              vertical: Dimensions.height20,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Dimensions.radius20),
                topRight: Radius.circular(Dimensions.radius20),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  index == 0
                      ? Icons.macro_off
                      : index == 1
                          ? Icons.media_bluetooth_off
                          : Icons.menu,
                  size: Dimensions.width45,
                  color: AppColors.mainColor,
                ),
                Text(
                  index == 0
                      ? 'Order for Food'
                      : index == 1
                          ? 'Easy Payment'
                          : 'Fast Delivery',
                  style: TextStyle(
                    color: AppColors.mainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: Dimensions.font32,
                  ),
                ),
                Text(
                  'lorem text invisible for this website lorem text invisible for this website lorem text invisible for this website lorem text invisible for this website lorem text invisible for this website',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: Dimensions.font12,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: Dimensions.width4,
                      width: Dimensions.width20,
                      margin: EdgeInsets.only(
                        right: Dimensions.width4,
                        top: Dimensions.height10,
                      ),
                      decoration: BoxDecoration(
                        color: index == 0
                            ? AppColors.mainColor
                            : AppColors.mainColorAccent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Container(
                      height: Dimensions.width4,
                      width: Dimensions.width20,
                      margin: EdgeInsets.only(
                        right: Dimensions.width4,
                        top: Dimensions.height10,
                      ),
                      decoration: BoxDecoration(
                        color: index == 1
                            ? AppColors.mainColor
                            : AppColors.mainColorAccent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Container(
                      height: Dimensions.width4,
                      width: Dimensions.width20,
                      margin: EdgeInsets.only(
                        right: Dimensions.width4,
                        top: Dimensions.height10,
                      ),
                      decoration: BoxDecoration(
                        color: index == 2
                            ? AppColors.mainColor
                            : AppColors.mainColorAccent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    if (index != 2) {
                      setState(() {
                        index++;
                      });
                    } else {
                      Get.offAll(() => const HomeView());
                    }
                  },
                  child: Container(
                    height: Dimensions.height40,
                    width: Dimensions.width180,
                    margin: EdgeInsets.symmetric(
                      vertical: Dimensions.height20,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        Dimensions.radius20,
                      ),
                      color: AppColors.mainColor,
                    ),
                    child: Center(
                      child: Text(
                        index == 2 ? 'Get Started' : 'Next',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
