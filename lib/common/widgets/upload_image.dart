import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/widgets/custom_shapes/containers/widget_rounded.dart';
import 'package:billy/common/widgets/images/rounded_image.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:velocity_x/velocity_x.dart';

class XUploadImage extends StatelessWidget {
  const XUploadImage({
    super.key, 
    required this.file,
    required this.onPressed,
    this.title = 'Add image',
    this.size = 65
  });
  final String file;
  final String title;
  final double size;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
  return SizedBox(
    width: double.infinity,
    child: Column(
      children: [
        file.isNotEmpty
          ?XRoundedImage(
              imageUrl: file, 
              size: size,
              radius: 10,
              isNetworkImage: file.isNotEmpty,
            )
          : XWidgetRounded(
            radius: 10.0,
            widget: SizedBox(
              height: size,
              width: size,
              child: Center(
                child: Image.asset(XImages.addImage, height: 25, width: 25, color: Colors.grey[800],),
              )
            )
          ),
          Text(title.tr, style: Theme.of(context).textTheme.labelMedium)
      ],
    ).onInkTap(onPressed)
  );
  }
}