import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';

class ShowDeliveryAddress extends StatelessWidget {
  final String title;
  final String address;
  const ShowDeliveryAddress({
    super.key,
    required this.title,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      leading: Icon(
        FontAwesomeIcons.house,
        size: Dimensions.height30,
        color: AppColors.secondaryColor,
      ),
      title: HeadingText(
        text: title,
        size: Dimensions.font20,
        color: Colors.black,
      ),
      subtitle: Text(
        address,
        style: TextStyle(
          fontSize: Dimensions.font16,
        ),
      ),
    );
  }
}
