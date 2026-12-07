import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';
import 'package:islami_app/core/AppColors/quran_resources.dart';

import '../core/AppColors/app_size.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late int index;
  String suraContent = '';
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      getSuraDetails(index);

    });
  }
  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    index=ModalRoute.of(context)?.settings.arguments as int;
    return Scaffold(
      backgroundColor: AppColors.darkColor,
      appBar: AppBar(
        backgroundColor: AppColors.darkColor,
        title: Text(
          "${QuranResources.suraNamesEnglish[index]}",
          style: AppStyles.bold20White.copyWith(color: AppColors.goldColor),
        ),
        centerTitle: true,
        leading: Icon(Icons.arrow_back, color: AppColors.goldColor),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * .02),
        child: Column(
          spacing: height*.02,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(Appassets.leftCorner_sura_details),
                Text(
                  "${QuranResources.suraNamesArabic[index]}",
                  style: AppStyles.bold24Black.copyWith(
                    color: AppColors.goldColor,
                  ),
                ),
                Image.asset(Appassets.rightCorner_sura_details),
              ],
            ),
            Expanded(child:SingleChildScrollView(
              child: Text(suraContent,
                textDirection: TextDirection.rtl,
                style: AppStyles.bold20Gold,
              ),
            ))


          ],
        ),
      ),
      bottomNavigationBar: Image.asset(Appassets.footer_sura_details),
    );
  }

  getSuraDetails(int index) async
  {
    String suraDetails= await rootBundle.loadString("assets/sura/suras/${index+1}.txt");
    suraContent=suraDetails;
    setState(() {

    });

  }
}
