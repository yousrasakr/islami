import 'package:blendmask/blendmask.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/radio.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/reciters.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';

import '../../../core/AppColors/app_size.dart';

class RadioTab extends StatefulWidget {
  RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  @override
  bool isRadioSelected = true;
  bool isRecitersSelected = false;

  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width = AppSize.getWidth(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * .02),
      child: Column(
        spacing: height * .01,
        children: [
          Row(
            spacing: width * .01,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildElevatedButton(
                text: "Radio",
                isSelected: isRadioSelected,
                onPressed: () {
                  setState(() {
                    isRadioSelected = true;
                    isRecitersSelected = false;
                  });
                },
              ),
              _buildElevatedButton(
                text: "Reciters",
                isSelected: isRecitersSelected,
                onPressed: () {
                  setState(() {
                    isRadioSelected = false;
                    isRecitersSelected = true;
                  });
                },
              ),
            ],
          ),
          Expanded(child: isRecitersSelected ? Reciters() : optionRadio()),
        ],
      ),
    );
  }

  ElevatedButton _buildElevatedButton({
    required String text,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? AppColors.goldColor
            : AppColors.darkColor,
        minimumSize: const Size(185, 40),
      ),
      child: Text(
        text,
        style: isSelected ? AppStyles.bold16Black : AppStyles.bold16White,
      ),
    );
  }
}
