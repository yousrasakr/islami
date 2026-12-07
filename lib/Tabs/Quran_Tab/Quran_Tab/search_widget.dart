import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/app_colors.dart';

class SearchWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const SearchWidget({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: AppStyles.bold16White,
      cursorColor: AppColors.goldColor,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.goldColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.goldColor),
        ),
        hintText: 'Sura Name',
        hintStyle: AppStyles.bold16White,
        prefixIcon: SvgPicture.asset(Appassets.ic_search),
      ),
    );
  }
}