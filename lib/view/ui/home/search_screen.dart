import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:melodify/controller/providers/music_provider.dart';
import 'package:melodify/view/constants/app_images.dart';
import 'package:melodify/view/constants/app_paddings.dart';
import 'package:melodify/view/widgets/bg_image.dart';
import '../../constants/app_colors.dart';
import '../../widgets/button_animation.dart';
import '../../widgets/custom_shimmer.dart';
import 'music_player.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    return Scaffold(
      body: Stack(
        children: [
          BackgroundView(),
          Padding(
            padding: AppPaddings.mainBodyPadding,
            child: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 45),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppImages.backButton),
                          SizedBox(width: 5),
                          Text(
                            "Back",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(38),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                        child: Container(
                          padding: EdgeInsets.only(left: 15),
                          height: 54,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(1),
                            borderRadius: BorderRadiusGeometry.circular(38),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppImages.searchIcon,
                                color: AppColors.lightGrey,
                                height: 20,
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                child: TextFormField(
                                  controller: searchController,
                                  style: TextStyle(
                                    color: AppColors.blackBgColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.zero,
                                    hintText: "Search...",
                                    hintStyle: TextStyle(
                                      color: AppColors.lightTextColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.redColor,
                                  maximumSize: Size(120, 75),
                                  minimumSize: Size(120, 75),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(38),
                                  ),
                                ),
                                onPressed: () async {
                                  await ref.refresh(
                                    searchProvider(searchController.text),
                                  );
                                  setState(() {});
                                },
                                child: Text(
                                  "Search",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    ref
                        .watch(searchProvider(searchController.text))
                        .when(
                          data: (musicList) {
                            return musicList.isEmpty
                                ? Expanded(
                                    child: SizedBox(
                                      height: double.infinity,
                                      width: double.infinity,
                                      child: Text(
                                        "No Music Found!",
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  )
                                : Expanded(
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: musicList.length,
                                      padding: EdgeInsetsGeometry.only(top: 12),
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 10,
                                          ),
                                          child: ButtonAnimationWidget(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      MusicPlayer(
                                                        audioUrl:
                                                            musicList[index]
                                                                .audioUrl,
                                                        thumbnail:
                                                            musicList[index]
                                                                .thumbnailUrl,
                                                        name: musicList[index]
                                                            .name,
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(10),
                                              height: 170,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      10,
                                                    ),
                                                color: Colors.black.withOpacity(
                                                  0.15,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Stack(
                                                    children: [
                                                      Container(
                                                        height: 150,
                                                        width: 120,
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                10,
                                                              ),
                                                          child: Image.network(
                                                            musicList[index]
                                                                .thumbnailUrl,
                                                            height: 150,
                                                            width: 120,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                              horizontal: 8,
                                                              vertical: 8,
                                                            ),
                                                        height: 150,
                                                        width: 120,
                                                        decoration: BoxDecoration(
                                                          gradient: LinearGradient(
                                                            begin:
                                                                AlignmentGeometry
                                                                    .topCenter,
                                                            end: AlignmentGeometry
                                                                .bottomCenter,
                                                            colors: [
                                                              Colors
                                                                  .transparent,
                                                              Colors.black
                                                                  .withOpacity(
                                                                    0.80,
                                                                  ),
                                                            ],
                                                          ),
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              musicList[index]
                                                                  .name,
                                                              style: GoogleFonts.poppins(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                            SizedBox(height: 2),
                                                            Text(
                                                              musicList[index]
                                                                  .artistName,
                                                              style: GoogleFonts.poppins(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 10,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(width: 10),
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          musicList[index].name,
                                                          style: GoogleFonts.poppins(
                                                            shadows: [
                                                              BoxShadow(
                                                                blurRadius: 3,
                                                                offset: Offset(
                                                                  0,
                                                                  3,
                                                                ),
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                      0.20,
                                                                    ),
                                                                spreadRadius: 0,
                                                              ),
                                                            ],
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                        SizedBox(height: 2),
                                                        Text(
                                                          musicList[index]
                                                              .artistName,
                                                          style: GoogleFonts.poppins(
                                                            shadows: [
                                                              BoxShadow(
                                                                blurRadius: 3,
                                                                offset: Offset(
                                                                  0,
                                                                  3,
                                                                ),
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                      0.20,
                                                                    ),
                                                                spreadRadius: 0,
                                                              ),
                                                            ],
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                        SizedBox(height: 2),
                                                        Text(
                                                          musicList[index]
                                                              .releaseDate,
                                                          style: GoogleFonts.poppins(
                                                            shadows: [
                                                              BoxShadow(
                                                                blurRadius: 3,
                                                                offset: Offset(
                                                                  0,
                                                                  3,
                                                                ),
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                      0.20,
                                                                    ),
                                                                spreadRadius: 0,
                                                              ),
                                                            ],
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                          },
                          error: (error, stacktrace) {
                            return Expanded(
                              child: SizedBox(
                                height: double.infinity,
                                width: double.infinity,
                                child: Center(child: Text("Error $error")),
                              ),
                            );
                          },
                          loading: () {
                            return Expanded(
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: 10,
                                padding: AppPaddings.mainBodyPadding,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: CustomShimmer(
                                      height: 170,
                                      width: double.infinity,
                                      borderRadius: 10,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
