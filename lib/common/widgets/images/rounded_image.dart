import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:billy/common/widgets/shimmer_effect.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';

class XRoundedImage extends StatelessWidget {
  const XRoundedImage({
    super.key, 
    this.size = XSizes.avatarSm - 10, 
    required this.imageUrl, 
    this.applyImageRadius = true,
    this.border, 
    this.backgroundColor = XColors.light,
    this.fit = BoxFit.contain, 
    this.padding, 
    this.isNetworkImage = false,
    this.onPressed, 
    this.radius
  });

  final double size;
  final double? radius;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        padding: padding,
        decoration: BoxDecoration(border: border, color: backgroundColor, borderRadius: BorderRadius.circular(radius ?? size)),
        child: ClipRRect(
          borderRadius: applyImageRadius ? BorderRadius. circular(radius ?? size) : BorderRadius.zero,
          child: imageUrl.isEmpty
            ? Image(
                fit: fit, 
                width: size,
                height: size,
                image: const AssetImage(XImages.noImage) as ImageProvider
              )
            : isNetworkImage && imageUrl != XImages.userAvatar
            ? CachedNetworkImage(
                fit: fit,
                // color: overlayColor,
                imageUrl: imageUrl,
                progressIndicatorBuilder: (context, url, downloadProgress) {
                  return  XShimmerEffect(width: size, height: size, radius: radius ?? size);
                },
              )
            : Image(
                fit: fit, 
                width: size,
                height: size,
                image: AssetImage(imageUrl) as ImageProvider
              ),
        ),
      ),
    );
  }
}