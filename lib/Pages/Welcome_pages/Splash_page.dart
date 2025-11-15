import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
    final PageController controller;
  const SplashPage({
    Key? key,
    required this.controller,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(Duration(seconds: 2),() {
        controller.nextPage(duration: Duration(milliseconds: 1), curve: Curves.bounceIn);
      },),
      builder: (context, asyncSnapshot) {
        return Scaffold(
          backgroundColor: Colors.orange,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  image: AssetImage('assets/Pictures/Chef_Pic.png'),
                  height: 120,
                  width: 120,
                ),
                SizedBox(height: 16),
                Text(
                  "Chef App".tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 36,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
