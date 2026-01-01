import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../constants/app_colors.dart';
import 'button_animation.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? themeColor;
  final String? icon;
  final bool? isLoading;

  const CustomButton(
      {super.key,
        required this.onTap,
        required this.title,
        this.themeColor,
        this.icon,
        this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return ButtonAnimationWidget(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 44,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: themeColor),
        child: isLoading != false
            ? Center(
          child: LoadingAnimationWidget.waveDots(
              color: Colors.white, size: 30),
        )
            : icon != null
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(icon!),
            SizedBox(width: 8,),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ],
        )
            : Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class CustomOutlinedButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? themeColor;

  const CustomOutlinedButton(
      {super.key, required this.onTap, required this.title, this.themeColor});

  @override
  Widget build(BuildContext context) {
    return ButtonAnimationWidget(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 44,
        width: double.infinity,
        decoration: BoxDecoration(
            border: Border.all(
                width: 1, color: themeColor ?? AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
            color: Colors.transparent),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
