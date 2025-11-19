// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:chef_app_project/Models/UserModel.dart';

class ProductEvent {}

class GetUserProduct extends ProductEvent {
  String LanguageCode;
  GetUserProduct({
    required this.LanguageCode,
  });
}

class GetOneMeal extends ProductEvent {
  int mealIndex;
  String languageCode;
  GetOneMeal({
    required this.mealIndex,
    required this.languageCode,
  });
}

class Login extends ProductEvent {
  Usermodel usermodel;
  Login({
    required this.usermodel,
  });
}

class DeleteMealEvent extends ProductEvent {
  int index;
  DeleteMealEvent({
    required this.index,
  });
}

class AddMeal extends ProductEvent {
  Productmodel meal;
  AddMeal({
    required this.meal,
  });
}

class Logout extends ProductEvent {}