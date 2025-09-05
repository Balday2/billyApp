import 'package:flutter/material.dart';
import 'package:billy/utils/constants/sizes.dart';

class XLineTile extends StatelessWidget {
  const XLineTile({
    super.key, 
    this.icon = const Icon(Icons.chevron_right, color: Colors.grey),
    required this.onPressed, 
    required this.title, 
    this.value
  });

  final Widget icon;
  final VoidCallback onPressed;
  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: XSizes.spaceBtwItems / 1.5),
        child: Row(
          children: [
            Expanded(
              flex: 3, 
              child: Text(title, style: Theme.of(context).textTheme.titleSmall, overflow: TextOverflow.ellipsis),
            ),
            Expanded(
              flex: 5,
              child: value != null
                ? Align(
                  alignment: Alignment.topRight,
                  child: Text(value!, style: Theme.of(context).textTheme.bodySmall, overflow: TextOverflow.ellipsis))
                : const Center()
            ),
            icon
          ],
        ),
      ),
    );
  }
}

class XLineTile2 extends StatelessWidget {
  const XLineTile2({super.key, required this.title, required this.subTitle});
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(subTitle, style: const TextStyle(
          fontWeight: FontWeight.bold
        ))
      ],
    );
  }
}