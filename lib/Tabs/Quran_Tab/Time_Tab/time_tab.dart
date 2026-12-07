import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:islami_app/Tabs/Quran_Tab/Time_Tab/prayers_times.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';

import '../../../core/AppColors/app_size.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width= AppSize.getWidth(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width*.0465),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height*.02,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: width*0.9,
                  height: height*.322,
                  decoration: BoxDecoration(
                    color: AppColors.goldColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                Positioned(
                  top: height*.01,
                  left: width*.03,
                  right: width*.03,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("16 Jul,\n2024",
                        style: AppStyles.bold16White,
                      ),
                      Text("Pray Time\nTuesday",
                        style: AppStyles.bold20Black,
                      ),
                      Text("09 Muh,\n1446",
                        style: AppStyles.bold16White,
                      ),

                    ],
                  ),
                ),
                CarouselSlider(
                  options: CarouselOptions(height: height*.137,
                    enlargeCenterPage: true,
                    viewportFraction: 0.3,
                    enlargeStrategy: CenterPageEnlargeStrategy.scale,
                  ),
                  items: [1,2,3,4,5].map((i) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [AppColors.darkColor,AppColors.gradientColor])
                            ),
                            child:Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 9),
                              child: Column(
                                children: [
                                  Text(PrayersTimes.prayersName[i-1],style: AppStyles.bold16White,),
                                  Text(PrayersTimes.prayersTime[i-1],style: AppStyles.bold32White,),
                                  Text(PrayersTimes.prayersAmPm[i-1],style: AppStyles.bold16White,),



                                ],
                              ),
                            ),
                        );
                      },
                    );
                  }).toList(),
                ),
                Positioned(
                  bottom: height*.04,
                  child: Row(
                    children: [
                      Text("Next Pray - 02:32",
                        style: AppStyles.bold16Black,
                      ),
                      Icon(Icons.volume_mute),
                    ],
                  ),
                ),
              ],
            ),
            Text("Azkar",
              style: AppStyles.bold16White,
            ),
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: width*.02,
                mainAxisSpacing: width*.01,
                childAspectRatio: 0.7,
              ),
              itemCount: 4,
                itemBuilder: (context, index) {
                  return Container(
                    width: 185,
                    height: 259,
                    decoration: BoxDecoration(
                      color: AppColors.darkColor,
                      border: BoxBorder.all(color: AppColors.goldColor),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(Appassets.morning_azkar),
                        Positioned(
                          bottom: height*.005,
                          child: Text("Evening Azkar",
                            style: AppStyles.bold20White,
                          ),
                        )
                      ],
                    ),
                  );
                },
            )
          ],

        ),
      ),
    );
  }
}
