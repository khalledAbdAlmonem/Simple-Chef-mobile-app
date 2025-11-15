import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    bool _isArabicEnabled = context.locale.languageCode == "ar";
    return Scaffold(
      appBar: myAppBar(text: "Settings"),
      body: Column(
        children: [
          SwitchListTile(
            title: Text("Arabic".tr(),style: TextStyle(fontWeight: FontWeight.w400,fontSize: 16),),
            activeThumbColor: Colors.orange,
            inactiveThumbColor: Colors.orange.shade200,
            inactiveTrackColor: Colors.orange.shade100,
            value: _isArabicEnabled,
            onChanged: (value) {
              setState(() {
                context.setLocale(Locale(_isArabicEnabled ? "en" : "ar"));
                _isArabicEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
