// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:chef_app_project/Pages/My_App_Pages/Home_Pages/Menu_Page.dart';
import 'package:chef_app_project/Pages/My_App_Pages/Profile_Pages/Profile_Page.dart';

class Myapppageview extends StatefulWidget {
  final PageController controller;
  Myapppageview({
    Key? key,
    required this.controller,
  }) : super(key: key);
  @override
  State<Myapppageview> createState() => _MyapppageviewState(controller: controller);
}

class _MyapppageviewState extends State<Myapppageview> {

  PageController controller;
  _MyapppageviewState({
    required this.controller,
  });

  PageController controllerpage = PageController();
  int currentpage=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: controllerpage,
        children: [
          MenuPage(),
          ProfilePage(controller: controller),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentpage,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Menu".tr(),
            activeIcon: Icon(Icons.home_outlined),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile".tr(),
            activeIcon: Icon(Icons.person),
          ),
        ],
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        onTap: (i) {
          controllerpage.animateToPage(i,duration: Duration(milliseconds: 500),curve: Curves.ease);
          setState(() =>
            currentpage = i);
        },
      ),
    );
  }
}
