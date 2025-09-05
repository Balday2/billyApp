import 'package:flutter/material.dart';
import 'package:billy/utils/constants/sizes.dart';

class XIconLineTile extends StatelessWidget {
  const XIconLineTile({
    super.key, 
    required this.title, 
    required this.onPressed,
    this.icon,
    this.iconRight = const Icon(Icons.chevron_right, color: Colors.grey)
  });
  final String title;
  final VoidCallback onPressed;
  final Widget? icon;
  final Widget iconRight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if(icon != null)...[
                icon!
              ],
              const SizedBox(width: XSizes.spaceBtwItems/2),
              Text(title, style: Theme.of(context).textTheme.titleSmall),
            ],
          ),
          iconRight 
        ],
      ),
    );
  }
}