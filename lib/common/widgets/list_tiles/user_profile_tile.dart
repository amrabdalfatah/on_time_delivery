import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/images/circular_image.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({
    super.key,
    required this.onPressed,
  });

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircularImage(
        image: OImages.appLogoPng,
        width: 50,
        height: 50,
        padding: 0,
      ),
      title: Text(
        'Amr Abdalfatah',
        style: Theme.of(context)
            .textTheme
            .headlineSmall!
            .apply(color: OColors.white),
      ),
      subtitle: Text(
        'amr@gmail.com',
        style:
            Theme.of(context).textTheme.bodyMedium!.apply(color: OColors.white),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: const Icon(
          Iconsax.edit,
          color: OColors.white,
        ),
      ),
    );
  }
}
