import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:melodify/controller/providers/music_provider.dart';
import 'package:melodify/view/ui/home/search_screen.dart';
import 'package:melodify/view/widgets/button_animation.dart';
import 'package:melodify/view/widgets/custom_shimmer.dart';
import 'package:melodify/view/widgets/screen_transitions.dart';
import '../../../controller/providers/audio_player_provider.dart';
import '../../../controller/services/audio_player_services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../../constants/app_paddings.dart';
import '../../widgets/bg_image.dart';
import 'music_player.dart';
class MusicList extends HookConsumerWidget {
  const MusicList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final randomMusicData = ref.watch(randomMusicProvider);
    final popularMusicData = ref.watch(popularMusicProvider);
    final playbackStatus = ref.watch(audioPlayerNotifierProvider);
    final audioPlayerNotifier = ref.read(audioPlayerNotifierProvider.notifier);
    useEffect(() {
      ref.refresh(randomMusicProvider);
      ref.refresh(popularMusicProvider);
      return null;
    }, []);
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundView(),
          SafeArea(
            child: Column(
                        children: [
                          const SizedBox(height: 20.0),
                          FadeInLeft(
                            duration: const Duration(milliseconds: 100),
                            child: Padding(
                              padding: AppPaddings.mainBodyPadding,
                              child: InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: (){
                                  Navigator.push(context, SizeTransition5(SearchScreen()));
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SvgPicture.asset(AppImages.searchIcon,color: Colors.transparent,),
                                    Text(
                                      "Melodify",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.whiteTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 20,
                                      ),
                                    ),
                                    SvgPicture.asset(AppImages.searchIcon,color: Colors.white,),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: AppPaddings.mainBodyPadding,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Quick Picks",style: GoogleFonts.poppins(color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600
                                ),),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          randomMusicData.when(data: (musicList){
                            return SizedBox(
                              height: 150,
                              width: double.infinity,
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: musicList.length,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  itemBuilder:(context,index){
                                    final duration = Duration(milliseconds: musicList[index].duration);
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: ButtonAnimationWidget(
                                        onTap: (){
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlayer(audioUrl: musicList[index].audioUrl, thumbnail: musicList[index].thumbnailUrl, name: musicList[index].name)));

                                        },
                                        child: Stack(
                                          children: [
                                            Container(
                                              height: 150,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadiusGeometry.circular(10)
                                              ),
                                              child: ClipRRect(
                                                  borderRadius: BorderRadiusGeometry.circular(10),
                                                  child: Image.network(musicList[index].thumbnailUrl,
                                                    height: 150,
                                                    width: 120,
                                                    fit: BoxFit.cover,
                                                  )),
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                              height: 150,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: AlignmentGeometry.topCenter,
                                                      end: AlignmentGeometry.bottomCenter,
                                                      colors: [
                                                        Colors.transparent,
                                                        Colors.black.withOpacity(0.80)
                                                      ]),
                                                  borderRadius: BorderRadiusGeometry.circular(10)
                                              ),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(musicList[index].name,
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.white,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 12
                                                    ),
                                                  ),
                                                  SizedBox(height: 2,),
                                                  Text(musicList[index].artistName,
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.white,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),
                                    );
                                  } ),
                            );
                          }, error: (error,stacktrace){
                            return Center(child: Text("error ${error}"),);
                          }, loading: (){
                            return SizedBox(
                              height: 150,
                              width: double.infinity,
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 10,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  itemBuilder:(context,index){
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: CustomShimmer( height: 150,
                                        width: 120,borderRadius: 10,)
                                    );
                                  } ),
                            );
                          }),

                          SizedBox(height: 20,),
                          Padding(
                            padding: AppPaddings.mainBodyPadding,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Popular Music",style: GoogleFonts.poppins(color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600
                                ),),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          popularMusicData.when(data: (popularList){
                            return Expanded(
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: popularList.length,
                                  padding: AppPaddings.mainBodyPadding,
                                  itemBuilder:(context,index){
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: ButtonAnimationWidget(
                                        onTap: (){
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlayer(audioUrl: popularList[index].audioUrl, thumbnail: popularList[index].thumbnailUrl, name: popularList[index].name)));
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(10),
                                          height: 170,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadiusGeometry.circular(10),
                                            color: Colors.black.withOpacity(0.15)
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Stack(
                                                children: [
                                                  Container(
                                                    height: 150,
                                                    width: 120,
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadiusGeometry.circular(10)
                                                    ),
                                                    child: ClipRRect(
                                                        borderRadius: BorderRadiusGeometry.circular(10),
                                                        child: Image.network(popularList[index].thumbnailUrl,
                                                          height: 150,
                                                          width: 120,
                                                          fit: BoxFit.cover,
                                                        )),
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                                    height: 150,
                                                    width: 120,
                                                    decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                            begin: AlignmentGeometry.topCenter,
                                                            end: AlignmentGeometry.bottomCenter,
                                                            colors: [
                                                              Colors.transparent,
                                                              Colors.black.withOpacity(0.80)
                                                            ]),
                                                        borderRadius: BorderRadiusGeometry.circular(10)
                                                    ),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(popularList[index].name,
                                                          style: GoogleFonts.poppins(
                                                              color: Colors.white,
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12
                                                          ),
                                                        ),
                                                        SizedBox(height: 2,),
                                                        Text(popularList[index].artistName,
                                                          style: GoogleFonts.poppins(
                                                              color: Colors.white,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 10
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                ],
                                              ),
                                              SizedBox(width: 10,),
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(popularList[index].name,
                                                      style: GoogleFonts.poppins(
                                                          shadows: [
                                                            BoxShadow(
                                                                blurRadius: 3,
                                                                offset: Offset(0, 3),
                                                                color: Colors.black.withOpacity(0.20),
                                                                spreadRadius: 0
                                                            )
                                                          ],
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14
                                                    ),),
                                                    SizedBox(height: 2,),
                                                    Text(popularList[index].artistName,
                                                      style: GoogleFonts.poppins(
                                                          shadows: [
                                                            BoxShadow(
                                                                blurRadius: 3,
                                                                offset: Offset(0, 3),
                                                                color: Colors.black.withOpacity(0.20),
                                                                spreadRadius: 0
                                                            )
                                                          ],
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14
                                                    ),),
                                                    SizedBox(height: 2,),
                                                    Text(popularList[index].releaseDate,
                                                      style: GoogleFonts.poppins(
                                                        shadows: [
                                                          BoxShadow(
                                                            blurRadius: 3,
                                                            offset: Offset(0, 3),
                                                            color: Colors.black.withOpacity(0.20),
                                                            spreadRadius: 0
                                                          )
                                                        ],
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14
                                                    ),),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  } ),
                            );
                          }, error: (error,stacktrace){
                            return Center(child: Text("error ${error}",style: GoogleFonts.poppins(color: Colors.white),));
                          }, loading: (){
                            return Expanded(
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: 10,
                                  padding: AppPaddings.mainBodyPadding,
                                  itemBuilder:(context,index){
                                    return Padding(
                                      padding:  EdgeInsets.only(bottom: 10),
                                      child: CustomShimmer(height: 170,
                                        width: double.infinity,borderRadius: 10,)
                                    );
                                  } ),
                            );
                          })
                        ],
                      ),

          ),
        ],
      ),
    );
  }
}

class AudioProgressButton extends StatelessWidget {
  final PlaybackStatus? playbackStatus;
  final VoidCallback onTap;

  const AudioProgressButton({
    super.key,
    required this.playbackStatus,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = playbackStatus != null;
    final progress =
        isActive && playbackStatus!.totalDuration.inMilliseconds > 0
        ? playbackStatus!.currentPosition.inMilliseconds /
              playbackStatus!.totalDuration.inMilliseconds
        : 0.0;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 45,
        width: 45,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: isActive ? progress : 0.0,
              strokeWidth: 2.5,
              backgroundColor: AppColors.whiteTextColor,
              valueColor: AlwaysStoppedAnimation<Color>(
                isActive ? AppColors.primaryColor : AppColors.whiteTextColor,
              ),
            ),
            Container(
              height: 35,
              width: 35,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: Center(
                child: SvgPicture.asset(
                  isActive && playbackStatus!.state == PlaybackState.playing
                      ? AppImages.playIcon
                      : AppImages.pauseIcon,
                  height: 18,
                  width: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
