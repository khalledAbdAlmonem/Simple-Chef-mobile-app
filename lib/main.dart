import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Pages/My_App_Pages/MyAppPageView.dart';
import 'package:chef_app_project/Pages/Welcome_pages/Change_lang_page.dart';
import 'package:chef_app_project/Pages/Welcome_pages/Login_page.dart';
import 'package:chef_app_project/Pages/Welcome_pages/Splash_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translation',
      fallbackLocale: Locale('en'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    PageController controller = PageController();
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => ProductBloc())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        home: PageView(
          physics: NeverScrollableScrollPhysics(),
          controller: controller,
          children: [
            SplashPage(controller: controller),
            ChangeLangPage(controller: controller),
            LoginPage(controller: controller),
            Myapppageview(controller: controller),
          ],
        ),
      ),
    );
  }
}
