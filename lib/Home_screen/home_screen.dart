import 'package:flutter/material.dart';
import 'package:islami_app/Tabs/Quran_Tab/Hadith_Tab/hadith_tab.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/radio_tab.dart';
import 'package:islami_app/Tabs/Quran_Tab/Sebha_Tab/sebha_tab.dart';
import 'package:islami_app/Tabs/Quran_Tab/Time_Tab/time_tab.dart';
import 'package:islami_app/Tabs/Quran_Tab/Quran_Tab/quran_tab.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';
import 'package:islami_app/core/AppColors/app_size.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabsList = [
    QuranTab(),
    HadithTab(),
    RadioTab(),
    SebhaTab(),
    TimeTab(),
  ];
  List<String> bgList = [
    Appassets.quranBg,
    Appassets.hadithBg,
    Appassets.radioBg,
    Appassets.sebhaBg,
    Appassets.timeBg,
  ];

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return Scaffold(
      backgroundColor: AppColors.darkColor,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.goldColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: AppStyles.bold12White,
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          _buildBottomNavBar(
            svgPath: Appassets.ic_quran,
            label: "Quran",
            index: 0,
          ),
          _buildBottomNavBar(
            svgPath: Appassets.ic_hadith,
            label: "Hadith",
            index: 1,
          ),
          _buildBottomNavBar(
            svgPath: Appassets.ic_radio,
            label: "Radio",
            index: 2,
          ),
          _buildBottomNavBar(
            svgPath: Appassets.ic_sebha,
            label: "Sebha",
            index: 3,
          ),
          _buildBottomNavBar(
            svgPath: Appassets.ic_time,
            label: "Times",
            index: 4,
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            bgList[selectedIndex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Column(
              children: [
                Image.asset(Appassets.logoPath),
                Expanded(child: tabsList[selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavBar({
    required String svgPath,
    required int index,
    required String label,
  }) {
    final bool isSelected = selectedIndex == index;

    return BottomNavigationBarItem(
      label: label,
      icon: isSelected
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 17, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(66),
                color: AppColors.iconDarkColor,
              ),

              child: SvgPicture.asset(
                svgPath,
                colorFilter: ColorFilter.mode(
                  isSelected ? Colors.white : Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            )
          : SvgPicture.asset(
              svgPath,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.white : Colors.black,
                BlendMode.srcIn,
              ),
            ),
    );
  }
}
