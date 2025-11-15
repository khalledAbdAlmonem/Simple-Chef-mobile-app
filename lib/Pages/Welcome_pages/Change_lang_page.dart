// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum LanguageType { English, Arabic }

class ChangeLangPage extends StatelessWidget {
  final PageController controller;
  const ChangeLangPage({
    Key? key,
    required this.controller,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 375,
        height: 830.15,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Pictures/Orange_Lang_Backscreen.png'),
            fit: BoxFit.fitHeight
          ),
        ),
        child: Center(
          child: ListView(
            children: [
              SizedBox(height: 116,),
              Image(
                image: AssetImage('assets/Pictures/Chef_Pic.png'),
                height: 120,
                width: 120,
              ),
              SizedBox(height: 16),
              Center(
                child: Text(
                  "Welcome to Chef App".tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 36,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 54),
              Center(
                child: Text(
                  "Please choose your language".tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 24,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 120),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  languageChangeButtom(LanguageType.English,context),
                  languageChangeButtom(LanguageType.Arabic,context),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget languageChangeButtom(LanguageType Language, BuildContext context) {
    return Container(
      width: 140,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black,
      ),
      child: InkWell(
        onTap: () {
          if(Language == LanguageType.English){
           context.setLocale(Locale("en"));
          }else if (Language == LanguageType.Arabic){
           context.setLocale(Locale("ar"));
          }else{
            print("Error 0x123");
          }
          controller.nextPage(duration: Duration(microseconds: 1), curve: Curves.bounceIn);
        },
        child: Center(
          child: Text(
            (Language == LanguageType.English
                ? "English"
                : (Language == LanguageType.Arabic 
                ? "العربية" 
                : "Error 0x123")),
            style: TextStyle(
              fontWeight: FontWeight.w700, 
              fontSize: 24,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
