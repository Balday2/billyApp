import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/utils/constants/colors.dart';

class XTextButton extends StatelessWidget {
  const XTextButton({
    super.key, 
    this.label = 'Save',
    required this.onPressed, 
    this.loading = false
  });
  final String label;
  final Function() onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: loading
        ? const XCircularProgress()
        : Text(label.tr, style: Theme.of(context).textTheme.titleMedium!.apply(color: XColors.primary))
    );
  }
}