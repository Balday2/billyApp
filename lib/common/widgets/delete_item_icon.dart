import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class XDeleteItemIcon extends StatelessWidget {
  const XDeleteItemIcon({
    super.key, 
    required this.firstClick, 
    required this.onClickFirst, 
    required this.onDelete
  });
  final bool firstClick;
  final VoidCallback onClickFirst;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    if(firstClick){
      return InkWell(
        onTap: onDelete,
        child: const Icon( Iconsax.info_circle, color: Colors.redAccent, size: 15.0)
      );
    }
    return InkWell(
      onTap: onClickFirst,
      child: const Icon( Iconsax.trash, color: Colors.redAccent, size: 15.0)
    );
  }
}