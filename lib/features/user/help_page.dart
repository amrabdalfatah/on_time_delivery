import 'package:flutter/material.dart';
import 'package:on_time_delivery/core/widgets/waiting_new_version.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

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
    //     ListTile(
    //       onTap: () {},
    //       title: Text('Website'),
    //       leading: Icon(
    //         Icons.web_sharp,
    //         color: AppColors.secondaryColor,
    //       ),
    //     ),
    //     ListTile(
    //       onTap: () {},
    //       title: Text('Whatsapp'),
    //       leading: Icon(
    //         FontAwesomeIcons.whatsapp,
    //         color: AppColors.secondaryColor,
    //       ),
    //     ),
    //     ListTile(
    //       onTap: () {},
    //       title: Text('Facebook'),
    //       leading: Icon(
    //         FontAwesomeIcons.facebook,
    //         color: AppColors.secondaryColor,
    //       ),
    //     ),
    //     ListTile(
    //       onTap: () {},
    //       title: Text('Instagram'),
    //       leading: Icon(
    //         FontAwesomeIcons.instagram,
    //         color: AppColors.secondaryColor,
    //       ),
    //     ),
    //   ],
    // );
  }
}
