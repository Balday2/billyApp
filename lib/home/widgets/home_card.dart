import 'package:flutter/material.dart';

class XHomeCard extends StatelessWidget {
  const XHomeCard({
    super.key, required this.icon, 
    required this.title, required this.onTap, 
    this.iconSize = 100.0,
    this.subTitle = ''
  });
  final String icon;
  final String title;
  final String subTitle;
  final double iconSize;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5.0,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
          child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex:3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.headlineMedium),
                        Text(subTitle)
                      ],
                    ),
                  ),
                  Image.asset(icon, height: iconSize, width: iconSize),
                ],
              ),
        )
      ),
    );
  }
}