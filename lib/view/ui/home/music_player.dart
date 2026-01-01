import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../controller/providers/audio_player_provider.dart';
import '../../../controller/services/audio_player_services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../../constants/app_paddings.dart';
import '../../widgets/back_button.dart';
import '../../widgets/bg_image.dart';
import '../../widgets/button_animation.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/image_box.dart';

class MusicPlayer extends HookConsumerWidget {
  final String audioUrl;
  final String thumbnail;
  final String name;

  const MusicPlayer({
    super.key,
    required this.audioUrl,
    required this.thumbnail,
    required this.name,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print(":url ${audioUrl}");
    final playbackStatus = ref.watch(audioPlayerNotifierProvider);
    final audioPlayerNotifier = ref.read(audioPlayerNotifierProvider.notifier);
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundView(),
          SafeArea(
            child: Padding(
              padding: AppPaddings.mainBodyPadding,
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  FadeInLeft(
                    duration: const Duration(milliseconds: 100),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomBackButton(),
                        Text(
                          "Now Playing",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                        CustomBackButton(color: Colors.transparent),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      color: AppColors.textFieldBg,
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 28,
                          spreadRadius: 20,
                          offset: const Offset(0, 14),
                          color: AppColors.primaryColor.withOpacity(0.20),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: thumbnail == ""
                          ? SvgPicture.asset(AppImages.musicIcon)
                          : ImageBox(
                              loadingSize: 20,
                              imageUrl: thumbnail,
                              height: 200,
                              width: 200,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        formatDuration(playbackStatus.currentPosition),
                        style: GoogleFonts.inter(
                          color: AppColors.whiteTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: AppColors.primaryColor,
                            inactiveTrackColor: AppColors.whiteTextColor,
                            trackHeight: 2.5,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 7.0,
                            ),
                          ),
                          child: Slider(
                            activeColor: AppColors.primaryColor,
                            inactiveColor: AppColors.whiteTextColor,
                            min: 0,
                            max: playbackStatus.totalDuration.inSeconds
                                .toDouble(),
                            onChanged: (value) async {
                              final position = Duration(seconds: value.toInt());
                              await audioPlayerNotifier.seekTo(position);
                            },
                            value: playbackStatus.currentPosition.inSeconds
                                .toDouble()
                                .clamp(
                                  0,
                                  playbackStatus.totalDuration.inSeconds
                                      .toDouble(),
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        formatDuration(playbackStatus.totalDuration),
                        style: GoogleFonts.inter(
                          color: AppColors.whiteTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ButtonAnimationWidget(
                        onTap: () {
                          audioPlayerNotifier.toggleLooping();
                        },
                        child: SvgPicture.asset(
                          AppImages.repeatIcon,
                          color: audioPlayerNotifier.isLooping
                              ? AppColors.primaryColor
                              : AppColors.greyTextColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonAnimationWidget(
                        onTap: () {
                          audioPlayerNotifier.rewind();
                        },
                        child: SvgPicture.asset(AppImages.rewindIcon),
                      ),
                      ButtonAnimationWidget(
                        onTap: () {
                          if (playbackStatus.state == PlaybackState.playing) {
                            audioPlayerNotifier.pauseAudio();
                          } else {
                            audioPlayerNotifier.playAudio(audioUrl);
                          }
                        },
                        child: Container(
                          height: 58,
                          width: 58,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryColor,
                                AppColors.textFieldBg,
                              ],
                            ),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              playbackStatus.state == PlaybackState.playing
                                  ? AppImages.playIcon
                                  : AppImages.pauseIcon,
                            ),
                          ),
                        ),
                      ),
                      ButtonAnimationWidget(
                        onTap: () {
                          audioPlayerNotifier.forward();
                        },
                        child: SvgPicture.asset(AppImages.forwordIcon),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }
}
