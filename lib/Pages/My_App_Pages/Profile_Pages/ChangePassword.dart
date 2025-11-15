import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Changepassword extends StatefulWidget {
  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  bool _obscureNewPass = false;
  bool _obscureoldPass = false;
  bool _obscureConfirmPass = false;

  TextEditingController oldPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmNewPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(text: "Change Password"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          children: [
            SizedBox(height: 40),
            SizedBox.square(
              dimension: 300,
              child: Image.asset('assets/Pictures/Lock.png'),
            ),
            SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Change Password".tr(),
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            SizedBox(height: 24),
            inputTextFieldObscure(
              controller: oldPassController,
              hintText: "Old password",
              obscureText: _obscureoldPass,
              onPressedIcon: () {
                setState(() {
                  _obscureoldPass = !_obscureoldPass;
                });
              },
            ),
            SizedBox(height: 24),
            inputTextFieldObscure(
              controller: newPassController,
              hintText: "New password",
              obscureText: _obscureNewPass,
              onPressedIcon: () {
                setState(() {
                  _obscureNewPass = !_obscureNewPass;
                });
              },
            ),
            SizedBox(height: 24),
            inputTextFieldObscure(
              controller: confirmNewPassController,
              hintText: "Confirm New password",
              obscureText: _obscureConfirmPass,
              onPressedIcon: () {
                setState(() {
                  _obscureConfirmPass = !_obscureConfirmPass;
                });
              },
            ),
            SizedBox(height: 40),
            mainBottomPage(buttonText: "Reset Password", onPressed: (){
              if(context.read<ProductBloc>().user.password == oldPassController.text){
                if(newPassController.text == confirmNewPassController.text){
                  context.read<ProductBloc>().user.password = newPassController.text;

                  oldPassController = TextEditingController();
                  newPassController = TextEditingController();
                  confirmNewPassController = TextEditingController();
                }else{
                  MySnackBar(context: context, text: "The confirm and password aren't match");
                }
              }else{
                MySnackBar(context: context, text: "The old passowrd aren't true");
              }
            })
          ],
        ),
      ),
    );
  }
}
