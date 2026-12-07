import 'package:blendmask/blendmask.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/AppColors/appStyles/app_styles.dart';
import '../../../core/AppColors/app_assets/appAssets.dart';
import '../../../core/AppColors/app_colors.dart';
import '../../../core/AppColors/app_size.dart';

class ListViewWidget extends StatefulWidget {
  String text;
  ListViewWidget({super.key, required this.text});

  @override
  State<ListViewWidget> createState() => _ListViewWidgetState();
}

class _ListViewWidgetState extends State<ListViewWidget> {
  bool isButtonTapped = false;

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width = AppSize.getWidth(context);
    return ListView.separated(
      itemBuilder: (context, index) {
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: height * .15,
              width: width * .75,
              decoration: BoxDecoration(
                color: AppColors.goldColor,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Positioned(
              top: height * .01,
              child: Text(widget.text, style: AppStyles.bold20Black),
            ),
            BlendMask(
              blendMode: BlendMode.darken,
              child: Image.asset(Appassets.radio_decoration),
            ),
            Positioned(
              bottom: height * .01,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isButtonTapped = true;
                      });
                    },
                    icon: isButtonTapped
                        ? Icon(
                            Icons.pause,
                            color: AppColors.darkColor,
                            size: 44,
                          )
                        : Icon(
                            Icons.play_arrow,
                            color: AppColors.darkColor,
                            size: 44,
                          ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.multitrack_audio,
                      color: AppColors.darkColor,
                      size: 44,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: height * .01);
      },
      itemCount: 10,
    );
  }
}
