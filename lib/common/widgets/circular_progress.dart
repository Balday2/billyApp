import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:billy/utils/constants/sizes.dart';

class XCircularProgress extends StatelessWidget {
  const XCircularProgress({
    super.key, this.tick = 1.0, 
    this.color = Colors.grey,
    this.padding = 10.0
  });
  final double tick;
  final Color color;
  final double padding;

  @override
  Widget build(BuildContext context) {
    if(Platform.isIOS){
      return Center(
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: SizedBox(
            height: XSizes.circularProgressSize,
            width: XSizes.circularProgressSize,
            child: CupertinoActivityIndicator(color: color, radius: XSizes.circularProgressSize)
          ),
        ),
      );
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SizedBox(
          height: XSizes.circularProgressSize + 7,
          width: XSizes.circularProgressSize + 7,
          child: Center(
            child: CircularProgressIndicator(
                strokeWidth: tick, valueColor: AlwaysStoppedAnimation<Color>(color)),
          ),
        ),
      ),
    );
  }
}