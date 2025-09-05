import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class XLoadingStep extends StatelessWidget {
  const XLoadingStep({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        height: 80,
        width: 80,
        child: CircularProgressIndicator(
          strokeWidth: 10.0,
          color: XColors.primary,
        ),
      )
    );
  }
}