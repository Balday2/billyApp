import 'package:flutter/material.dart';
import 'package:billy/utils/helpers/helper_functions.dart';

class XWidgetRounded extends StatelessWidget {
  const XWidgetRounded({
    super.key, 
    required this.widget, 
    this.padding = 10.0,
    this.radius = 100.0,
    this.withOpacity = 1.0,
    this.color,
    this.onPressed
  });
  final Widget widget;
  final double padding, withOpacity, radius;
  final Color? color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: color ?? XHelperFunctions.grey900or300().withOpacity(withOpacity)
        ),
        child: widget
      ),
    );
  }
}