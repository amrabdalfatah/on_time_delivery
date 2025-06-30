import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/utils/colors.dart';
import 'package:on_time_delivery/core/utils/dimensions.dart';
import 'package:on_time_delivery/core/widgets/heading_text.dart';

class ShowDataField extends StatelessWidget {
  final String title;
  final String value;
  const ShowDataField({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeadingText(
          text: title,
          size: Dimensions.font20,
        ),
        TextFormField(
          initialValue: value,
          readOnly: title == 'Email' || title == 'Phone Number' ? true : false,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                Dimensions.radius20,
              ),
              borderSide: BorderSide.none,
            ),
            fillColor: AppColors.secondaryColorAccent,
            filled: true,
          ),
        ),
      ],
    );
  }
}
