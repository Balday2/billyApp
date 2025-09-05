import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pull_down_button/pull_down_button.dart';

class XPopupMenu extends StatelessWidget {
  const XPopupMenu({super.key, required this.icon, required this.items});
  final Widget icon;
  final List<PopupModel> items;

  @override
  Widget build(BuildContext context) {
    if(!Platform.isIOS){
      return PullDownButton(
        itemBuilder: (context) => [
          ...items.map((item) => PullDownMenuItem(
              title: item.title,
              onTap: () => item.onTap(),
              icon: item.icon,
              isDestructive: item.isDestructive,
              enabled: item.enabled
            )
          )
        ],
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: showMenu,
          padding: EdgeInsets.zero,
          child: icon
        ),
      );
    }
    return PopupMenuButton<String>(
      icon: icon,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        for(var i=0; i<items.length; i++)...[
          PopupMenuItem<String>(
            onTap: () => items[i].onTap(),
            enabled: items[i].enabled,
            textStyle: Theme.of(context).textTheme.titleMedium,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(items[i].title, style: TextStyle(
                  fontWeight: FontWeight.normal,
                  color: items[i].isDestructive != true ? null : Colors.red)
                ),
                const SizedBox(width: 15),
                Icon(items[i].icon, size: 23.0, color: items[i].isDestructive != true ? null : Colors.red),
              ]
            )
          ),
          if(i<items.length-1)
          const PopupMenuDivider(),
        ]
      ],
    );
  }
}


class PopupModel {
  final String title;
  final Function() onTap;
  final IconData? icon;
  final bool isDestructive;
  final bool enabled;
  PopupModel({this.icon, this.isDestructive = false, this.enabled = true, required this.title, required this.onTap});
}