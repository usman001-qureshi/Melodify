import 'package:flutter/material.dart';
import 'package:melodify/view/constants/app_colors.dart';
import '../constants/app_images.dart';

class BackgroundView extends StatelessWidget {
  const BackgroundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
            end: AlignmentGeometry.topRight,
            colors: [
          AppColors.primaryColor,
          AppColors.redColor,
        ])
      ),
    );
  }
}
