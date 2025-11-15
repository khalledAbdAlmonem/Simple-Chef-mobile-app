import 'package:chef_app_project/Services/Login_Services/Login_Services.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void setupLocator(){
  getIt.registerLazySingleton<LoginServices>(() => LoginServices(),);
}