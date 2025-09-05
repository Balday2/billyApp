import 'package:flutter/material.dart';

class XCardOutlined extends StatelessWidget {
  const XCardOutlined({super.key, this.radius = 5.0, required this.child});
  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        side: BorderSide(color: Colors.grey[800]!, width: 0.5),
      ),
      color: Colors.transparent,
      child: child,
    );
  }
}