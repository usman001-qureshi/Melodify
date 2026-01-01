import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_images.dart';
import 'button_animation.dart';

class CustomBackButton extends HookConsumerWidget {
  final  Color?color;
  final VoidCallback? onTap;
  CustomBackButton({super.key,this.color,this.onTap});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ButtonAnimationWidget(
          onTap: (){
            if(onTap!=null){
              onTap;
            }
            Navigator.pop(context);
          },
          child: Container(
              padding: EdgeInsets.all(11),
              decoration: BoxDecoration(
                // color: Colors.red,
                borderRadius: BorderRadius.circular(100),
              ),
              child: SvgPicture.asset(AppImages.backButton,color:color?? Colors.white,)),
        ),
      ],
    );
  }
}
