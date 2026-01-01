import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class CustomShimmer extends StatelessWidget {
  final double height;
  final double width;
  final double borderRadius;


  const CustomShimmer({super.key,required this.height,required this.borderRadius,
  required this.width});

  @override
  Widget build(BuildContext context) {
    return Shimmer(child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(borderRadius)
      ),
    ));
  }
}
