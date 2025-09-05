// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:billy/common/widgets/images/rounded_image.dart';
// import 'package:billy/features/personalization/controllers/user_controller.dart';
// import 'package:billy/features/personalization/screens/profile/profile.dart';
// import 'package:billy/utils/constants/colors.dart';
// import 'package:billy/utils/constants/image_strings.dart';

// class UserProfileTile extends StatelessWidget {
//   const UserProfileTile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = UserController.instance;
//     return  ListTile(
//       leading:  const XRoundedImage(imageUrl: XImages.user, width: 50, height: 50, borderRadius: 50.0),
//       title: Text(controller.user.value.username, style: Theme.of(context).textTheme.headlineSmall!.apply(color: XColors.white)), 
//       subtitle: Text(controller.user.value.email, style: Theme.of(context).textTheme.bodyMedium!.apply(color: Colors.white)),
//       trailing: IconButton(onPressed: () => Get.to(const ProfileScreen()), icon: const Icon(Iconsax.edit, color: XColors.white))
//     );
//   }
// }