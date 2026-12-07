import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColors/Routes/routes.dart';
import 'package:islami_app/core/AppColors/appStyles/app_styles.dart';
import 'package:islami_app/core/AppColors/app_assets/appAssets.dart';
import 'package:islami_app/core/AppColors/quran_resources.dart';
import 'package:islami_app/core/AppColors/app_size.dart';

class SuraList extends StatelessWidget {
  final List<int> suraIndices;

  const SuraList({super.key, required this.suraIndices});

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);

    if (suraIndices.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            "No Sura Found",
            style: AppStyles.bold16White,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Suras List",
          style: AppStyles.bold16White,
        ),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final int realIndex = suraIndices[index];
            return InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(
                  Routes.SuraDetailsRouteName,
                  arguments: realIndex,
                );
              },
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(Appassets.sura_number),
                      Text(
                        "${realIndex + 1}",
                        style: AppStyles.bold20White,
                      ),
                    ],
                  ),
                  SizedBox(width: width * .05),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        QuranResources.suraNamesEnglish[realIndex],
                        style: AppStyles.bold20White,
                      ),
                      Text(
                        QuranResources.suraVersesCount[realIndex],
                        style: AppStyles.bold14White,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    QuranResources.suraNamesArabic[realIndex],
                    style: AppStyles.bold20White,
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (BuildContext context, index) {
            return Divider(
              color: Colors.white,
              thickness: 1,
              indent: width * .06,
              endIndent: width * .06,
            );
          },
          itemCount: suraIndices.length,
        ),
      ],
    );
  }
}