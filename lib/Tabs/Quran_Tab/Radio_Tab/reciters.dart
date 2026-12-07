import 'package:flutter/cupertino.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/list_view_widget.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/strings_radio.dart';

class Reciters extends StatelessWidget {
  const Reciters({super.key});

  @override
  Widget build(BuildContext context) {
    return ListViewWidget(text: stringRadio.reciterString);
  }
}
