import 'package:flutter/material.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.text,
    this.buttonTitle = 'View all',
    this.buttonClicked,
    this.textColor,
    this.showActionButton = true,
  });

  final String text, buttonTitle;
  final void Function()? buttonClicked;
  final Color? textColor;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.headlineSmall!.apply(
                color: textColor,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton)
          TextButton(
            onPressed: buttonClicked,
            child: Text(buttonTitle),
          ),
      ],
    );
  }
}
