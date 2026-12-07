import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';
import 'package:islami_app/core/AppColors/app_size.dart';

class MostRecentlyWidget extends StatelessWidget {
  const MostRecentlyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return Column(
      spacing: height * .01,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Most Recently", style: AppStyles.bold16White),
        SizedBox(
          height: height * .16,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                width: width * .658,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.goldColor,
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: width * .03,
                        top: height * .012,
                      ),
                      child: Column(
                        children: [
                          Text("Al-Anbiya", style: AppStyles.bold24Black),
                          Text("الأنبياء", style: AppStyles.bold24Black),
                          Text("112 Verses", style: AppStyles.bold14Black),
                        ],
                      ),
                    ),
                    Expanded(child: Image.asset(Appassets.quran_sura)),
                  ],
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: width * .023);
            },
            itemCount: 20,
          ),
        ),
      ],
    );
  }
}
