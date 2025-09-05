import 'package:flutter/material.dart';
import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/utils/constants/colors.dart';

class XFullButtonWithLoading extends StatelessWidget {
  const XFullButtonWithLoading({
    super.key,
    required this.onPressed,
    required this.title,
    this.loading = false,
    this.width = double.infinity, 
    this.style
  });
  final VoidCallback onPressed;
  final String title;
  final bool loading;
  final double width;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: style,
        child: loading ? const XCircularProgress() : Text(title),
      ),
    );
  }
}


ButtonStyle buttonStyleTertiary = ElevatedButton.styleFrom(
  foregroundColor: Colors.white, 
  backgroundColor: XColors.black, 
  side: const BorderSide(color: XColors.black), 
);