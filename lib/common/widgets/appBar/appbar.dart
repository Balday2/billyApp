import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:billy/utils/device/device_utils.dart';

class XAppBar extends StatelessWidget implements PreferredSizeWidget {
  const XAppBar({
    super.key, 
    this.title, 
    this.leadingIcon,
    this.actions, 
    this.leadingOnPressed,
    this.showBackArrow = true
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: XColors.primary,
        leading: showBackArrow 
          ? const BackButton(color: XColors.white)
          : leadingIcon != null 
              ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon)) 
              : const Center(),
          title: title,
          actions: actions
    );
  }
  
  
  @override
  Size get preferredSize => Size.fromHeight(XDeviceUtils.getAppBarHeight());
}