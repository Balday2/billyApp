import 'package:billy/common/widgets/popupmenu.dart';
import 'package:flutter/material.dart';

class XEditDeletePopup extends StatelessWidget {
  const XEditDeletePopup({super.key, required this.edit, required this.delete});
  final VoidCallback edit;
  final VoidCallback delete;

  @override
  Widget build(BuildContext context) {
    return XPopupMenu(
      icon: const Icon(Icons.more_horiz), 
      items: [
        PopupModel(title: 'Modifier', onTap: edit),
        PopupModel(
          title: 'Supprimer', 
          isDestructive: true,
          onTap: delete
        ),
      ]
    );
  }
}