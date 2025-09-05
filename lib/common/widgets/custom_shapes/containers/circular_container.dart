import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';

class XCircularContainer extends StatelessWidget {
  const XCircularContainer({
    super.key, 
    this.height = 400,
    this.width = 400,
    this.radius = 400,
    this.padding = 0,
    this.child, 
    this.margin,
    this.backgroundColor = XColors.white
  });

  final double? height;
  final double? width;
  final double radius;
  final double padding;
  final Widget? child;
  final EdgeInsets? margin;
  final Color backgroundColor;


  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor
      ),
    );
  }
}