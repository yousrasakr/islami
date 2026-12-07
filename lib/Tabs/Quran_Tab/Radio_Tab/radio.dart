import 'package:blendmask/blendmask.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/list_view_widget.dart';
import 'package:islami_app/Tabs/Quran_Tab/Radio_Tab/strings_radio.dart';
class optionRadio extends StatefulWidget {
  const optionRadio({super.key});

  @override
  State<optionRadio> createState() => _optionRadioState();
}

class _optionRadioState extends State<optionRadio> {
  @override
  Widget build(BuildContext context) {
    return ListViewWidget(text: stringRadio.radioString);
  }
}
