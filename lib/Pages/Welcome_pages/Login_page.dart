import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductState.dart';
import 'package:chef_app_project/Models/UserModel.dart';
import 'package:chef_app_project/Pages/Reset_Password_pages/Send_Code_Page.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  final PageController controller;
  LoginPage({required this.controller});
  @override
  State<LoginPage> createState() => _LoginPageState(controller: controller);
}

class _LoginPageState extends State<LoginPage> {
  final PageController controller;
  _LoginPageState({required this.controller});
  bool _obscure = true;

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          WelcomeBackTitleMassaage(),
          SizedBox(height: 103),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: inputTextField(
              controller: usernameController,
              hintText: "E-mail",
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: inputTextFieldObscure(
              controller: passwordController,
              hintText: "Password",
              obscureText: _obscure,
              onPressedIcon: () {
                setState(() {
                  _obscure = !_obscure;
                });
              },
            ),
          ),
          SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: InkWell(
              child: Text(
                "forget password?".tr(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey.shade600,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ResetPasswordPage()),
                );
              },
            ),
          ),
          SizedBox(height: 64),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: BlocListener<ProductBloc, ProductState>(
              listener: (context, state) {
                if (controller.page == 2) {
                  print(context.read<ProductBloc>().state.toString());
                  if (state is IncorrectUsernameOrPasswordState) {
                    MySnackBar(
                      context: context,
                      text: "Incorrect Username or password!!",
                    );
                  } else if (state is Leading) {
                    MySnackBar(context: context, text: "leading");
                  } else if (state is LeadedToken) {
                    usernameController = TextEditingController();
                    passwordController = TextEditingController();
                    controller.jumpToPage((controller.page! + 1).toInt());
                  } else if(state is InitState){
                    // Nothing
                  } else {
                    MySnackBar(
                      context: context,
                      text: "There are some error please try again",
                      errorsnackbar: true,
                    );
                  }
                }
              },
              child: mainBottomPage(
                buttonText: "Sign in",
                onPressed: () async {
                  if (context.read<ProductBloc>().state is! Leading) {
                    context.read<ProductBloc>().add(
                      Login(
                        usermodel: Usermodel(
                          username: usernameController.text,
                          password: passwordController.text,
                        ),
                      ),
                    );
                    usernameController.clear();
                    passwordController.clear();
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 72),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account?".tr(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(width: 10),
              InkWell(
                child: Text(
                  "Sign Up".tr(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.orange,
                  ),
                ),
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget WelcomeBackTitleMassaage() {
    return Container(
      width: 375,
      height: 222,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/Pictures/Orange_Login_Backscreen.png'),
          fit: BoxFit.fitWidth,
        ),
      ),
      child: Center(
        child: Text(
          "Welcome Back".tr(),
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 32,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
