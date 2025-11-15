import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SendCodePage extends StatefulWidget {
  @override
  State<SendCodePage> createState() => _SendCodePageState();
}

class _SendCodePageState extends State<SendCodePage> {
  bool _obscureNewPass = true;
  bool _obscureConfirmPass = true;

  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confrimNewPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(text: "Create new password"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            SizedBox.square(
              dimension: 300,
              child: Image.asset('assets/Pictures/Lock.png'),
            ),
            SizedBox(height: 26),
            Text(
              "Create new password".tr(),
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            inputTextFieldObscure(
              controller: newPasswordController,
              hintText: "New password",
              obscureText: _obscureNewPass,
              onPressedIcon: () {
                setState(() {
                  _obscureNewPass = !_obscureNewPass;
                });
              },
            ),
            SizedBox(height: 30),
            inputTextFieldObscure(
              controller: confrimNewPasswordController,
              hintText: "Confirm New password",
              obscureText: _obscureConfirmPass,
              onPressedIcon: () {
                setState(() {
                  _obscureConfirmPass = !_obscureConfirmPass;
                });
              },
            ),
            SizedBox(height: 26),
            mainBottomPage(buttonText: "Reset Passowrd", onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
