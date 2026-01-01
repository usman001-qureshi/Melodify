import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_images.dart';

class SearchBox extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String>? onChanged;

  const SearchBox({
    super.key,
    required this.searchController,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), color: AppColors.textFieldBg),
      child: Row(
        children: [
          SvgPicture.asset(
            AppImages.searchIcon,
            color: searchController.text.isEmpty
                ? AppColors.greyTextColor
                : Colors.white,
            height: 25,
            width: 25,
          ),
          Expanded(
              child: TextFormField(
                onChanged: onChanged,
                cursorColor: AppColors.whiteTextColor,
                controller: searchController,
                keyboardType: TextInputType.text,
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: AppColors.whiteTextColor),
                decoration: InputDecoration(
                    contentPadding: EdgeInsets.zero,
                    hintText: "Search here..",
                    hintStyle: GoogleFonts.poppins(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: AppColors.greyTextColor),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder:
                    const OutlineInputBorder(borderSide: BorderSide.none)),
              )),
        ],
      ),
    );
  }
}
