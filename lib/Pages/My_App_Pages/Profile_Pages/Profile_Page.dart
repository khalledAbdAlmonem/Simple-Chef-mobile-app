// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chef_app_project/Pages/My_App_Pages/Profile_Pages/ChangePassword.dart';
import 'package:chef_app_project/Pages/My_App_Pages/Profile_Pages/Edit_Profile_Page.dart';
import 'package:chef_app_project/Pages/My_App_Pages/Profile_Pages/Settings_Page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Models/UserModel.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';

class ProfilePage extends StatefulWidget {
  PageController controller;
  ProfilePage({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState(controller: controller);
}

class _ProfilePageState extends State<ProfilePage> {
  PageController controller;
  _ProfilePageState({
    required this.controller,
  });
  @override
  Widget build(BuildContext context) {
    Usermodel user = context.read<ProductBloc>().user;
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 74),
            editImageProvider(
              image: user.imageNetWork != ""
                  ? NetworkImage(user.imageNetWork)
                  : AssetImage("assets/Pictures/avatarboy.png"),
              widthAndHeight: 113,
              onTap: () {},
            ),
            SizedBox(height: 14),
            Text(
              user.name != "" ? user.name : "Enter your name".tr(),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 14),
            Text(
              "${user.username}@gmail.com",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 32),
            iconAndTextButton(
              icon: Icons.person_outline,
              text: "Edit Profile",
              color: Colors.black,
              onTap: ()async{
                await Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfilePage(),));
                setState(() {
                });
              }
            ),
            SizedBox(height: 24),
            iconAndTextButton(
              icon: Icons.visibility_off_outlined,
              text: "Password",
              color: Colors.black,
              onTap: ()async {
                await Navigator.push(context, MaterialPageRoute(builder: (context) => Changepassword()));
                setState(() {});
              },
            ),
            SizedBox(height: 24),
            iconAndTextButton(
              icon: Icons.settings_outlined,
              text: "Settings",
              color: Colors.black,
              onTap: ()async {
                await Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage(),));
                setState(() {});
              },
            ),
            SizedBox(height: 24),
            iconAndTextButton(
              icon: Icons.logout_outlined,
              text: "Logout",
              color: Colors.red,
              onTap: () {
                context.read<ProductBloc>().add(Logout());
                controller.jumpToPage(2);
              },
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget iconAndTextButton({
    required IconData icon,
    required String text,
    required Color color,
    required void Function() onTap,
  }) {
    return Row(
      children: [
        SizedBox(width: 24),
        Icon(icon, color: color, size: 24),
        SizedBox(width: 16),
        InkWell(
          onTap: onTap,
          child: Text(
            text.tr(),
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
