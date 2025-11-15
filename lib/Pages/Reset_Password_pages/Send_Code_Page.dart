import 'package:chef_app_project/Pages/Reset_Password_pages/Reset_Password_page.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ResetPasswordPage extends StatelessWidget {
  TextEditingController userNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(text: "Forget Password"),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              SizedBox.square(
                dimension: 300,
                child: Image.asset('assets/Pictures/Lock.png'),
              ),
              SizedBox(height: 26),
              Text(
                "Enter Your mail and we will send you code to rest your password",
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              inputTextField(
                controller: userNameController,
                hintText: "E-mail",
              ),
              SizedBox(height: 26),
              mainBottomPage(
                buttonText: "Send Code",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SendCodePage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
