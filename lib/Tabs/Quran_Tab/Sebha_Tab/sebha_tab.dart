import 'package:flutter/material.dart';
import 'package:islami_app/Tabs/Quran_Tab/Sebha_Tab/sebha_zekr.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_size.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  var tapCounter = 0;
  var zekrText = SebhaZekr.azkar[0];
  double turns = 0.0;
  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width = AppSize.getWidth(context);

    return Column(
      spacing: height * .02,
      children: [
        Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى ", style: AppStyles.bold36White),
        //Image.asset(Appassets.sebha_upper),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .058),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedRotation(
                turns: turns,
                duration: const Duration(seconds: 1),
                child: Image.asset(Appassets.sebha_body),
              ),
              Column(
                spacing: height * .01,
                children: [
                  Text(zekrText, style: AppStyles.bold36White),
                  InkWell(
                    onTap: () {
                      onTabSebha();
                      turns += 1 / 33;
                      setState(() {});
                    },
                    child: Text("${tapCounter}", style: AppStyles.bold36White),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  int zekrIndex = 0;
  void onTabSebha() {
    if (tapCounter < 33) {
      tapCounter++;
      zekrText = SebhaZekr.azkar[zekrIndex];
    } else if (zekrIndex == SebhaZekr.azkar.length - 1) {
      resetSebha();
    } else {
      tapCounter = 0;
      zekrText = SebhaZekr.azkar[++zekrIndex];
    }
  }

  void resetSebha() {
    tapCounter = 0;
    zekrIndex = 0;
    zekrText = SebhaZekr.azkar[0];
  }
}
