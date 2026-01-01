import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../constants/app_colors.dart';


class ImageBox extends StatelessWidget {
  final double loadingSize;
  final String imageUrl;
  final double height;
  final double width;
  final BoxFit fit;

  const ImageBox(
      {super.key,
        required this.imageUrl,
        required this.loadingSize,
        required this.height,
        required this.width,
        required this.fit});

  @override
  Widget build(BuildContext context) {
    return imageUrl == ""
        ? Icon(Icons.person,color: Colors.white,size: 30,)
        : CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      height: height,
      width: width,
      placeholder: (context, url) => Center(
          child: LoadingAnimationWidget.flickr(
              leftDotColor: AppColors.primaryColor,
              rightDotColor: AppColors.textFieldBg,
              size: loadingSize)),
      errorWidget: (context, url, error) =>
      const Icon(Icons.error, color: Colors.white),
    );
  }
}
