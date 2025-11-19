// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chef_app_project/Models/ProductModel.dart';

class ProductState {}

class InitState extends ProductState {}

class LeadedProducts extends ProductState {
  List<Productmodel> Products; 
  LeadedProducts({
    required this.Products,
  });
}

class LeadedToken extends ProductState {}

class LeadedMeal extends ProductState {
  Productmodel meal;
  LeadedMeal({
    required this.meal,
  });
}

class Leading extends ProductState {}

class DeleteMealSate extends ProductState{}

class ErorrState extends ProductState {
  String error_massage;
  ErorrState({
    required this.error_massage,
  });
}
class NoEnternetState extends ProductState{}
class IncorrectUsernameOrPasswordState extends ProductState{}
class EmptyDataState extends ProductState{}
class NoAuthorizeState extends ProductState{}
class ServerErrorState extends ProductState{}