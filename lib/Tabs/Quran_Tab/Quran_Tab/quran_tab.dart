import 'package:flutter/material.dart';
import 'package:islami_app/Tabs/Quran_Tab/Quran_Tab/most_recently_widget.dart';
import 'package:islami_app/Tabs/Quran_Tab/Quran_Tab/search_widget.dart';
import 'package:islami_app/Tabs/Quran_Tab/Quran_Tab/sura_list_widget.dart';
import 'package:islami_app/core/AppColors/quran_resources.dart';
import 'package:islami_app/core/AppColors/app_size.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filteredIndices = List.generate(114, (index) => index);
  String query = '';

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(
          spacing: height * .02,
          children: [
            SearchWidget(onChanged: searchSura),
            if (query.trim().isEmpty) const MostRecentlyWidget(),
            SuraList(suraIndices: filteredIndices),
          ],
        ),
      ),
    );
  }

  void searchSura(String text) {
    final trimmed = text.trim();
    setState(() {
      query = text;
      if (trimmed.isEmpty) {
        filteredIndices = List.generate(114, (index) => index);
      } else {
        final lowerText = trimmed.toLowerCase();
        filteredIndices = [
          for (int i = 0; i < 114; i++)
            if (QuranResources.suraNamesEnglish[i]
                .toLowerCase()
                .contains(lowerText) ||
                QuranResources.suraNamesArabic[i].contains(trimmed))
              i,
        ];
      }
    });
  }
}