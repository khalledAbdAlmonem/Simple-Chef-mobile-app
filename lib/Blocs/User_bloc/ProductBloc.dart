import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductState.dart';
import 'package:chef_app_project/ErrorException.dart';
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:chef_app_project/Models/UserModel.dart';
import 'package:chef_app_project/Services/Login_Services/Login_Services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  late Usermodel user;
  late List<Productmodel> productsList;

  LoginServices services = LoginServices();

  ProductBloc() : super(InitState()) {
    on<Login>((event, emit) async {
      emit(Leading());
      try {
        if (await services.Login(event.usermodel)) {
          user = event.usermodel;
          emit(LeadedToken());
        } else {
          emit(ErorrState(error_massage: "UnKnowError in login services"));
        }
      } on IncorrectUsernameOrPasswordException {
        emit(IncorrectUsernameOrPasswordState());
      } on NoEnterNetException {
        emit(NoEnternetState());
      } on NoAuthorizeException {
        emit(NoAuthorizeState());
      } on EmptyDataException {
        emit(EmptyDataState());
      } on ServerException {
        emit(ServerErrorState());
      } on ErorrState catch (e) {
        emit(ErorrState(error_massage: e.error_massage));
      } catch (e) {
        emit(ErorrState(error_massage: e.toString()));
      }
    });

    on<GetUserProduct>((event, emit) async {
      emit(Leading());
      try {
        productsList = await services.getProducts(event.LanguageCode);
        emit(LeadedProducts(Products: productsList));
      } catch (e) {
        if (e is EmptyDataException) {
          emit(EmptyDataState());
        } else if (e is NoAuthorizeException) {
          emit(NoAuthorizeState());
        } else if (e is NoEnterNetException) {
          emit(NoEnternetState());
        } else if (e is ServerException) {
          emit(ServerErrorState());
        } else if (e is NonKnowErrorException) {
          emit(ErorrState(error_massage: e.error_massage));
        } else {
          emit(ErorrState(error_massage: "UnKnowError"));
        }
      }
    });

    on<GetOneMeal>((event, emit) async {
      emit(Leading());
      try {
        Productmodel meal;
        meal = await services.getOneMeal(event.mealIndex, event.languageCode);
        emit(LeadedMeal(meal: meal));
      } catch (e) {
        if (e is EmptyDataException) {
          emit(EmptyDataState());
        } else if (e is NoAuthorizeException) {
          emit(NoAuthorizeState());
        } else if (e is NoEnterNetException) {
          emit(NoEnternetState());
        } else if (e is ServerException) {
          emit(ServerErrorState());
        } else if (e is NonKnowErrorException) {
          emit(ErorrState(error_massage: e.error_massage));
        } else {
          emit(ErorrState(error_massage: "UnKnowError"));
        }
      }
    });

    on<DeleteMealEvent>((event, emit) => services.deleteMeal(event.index));

    on<AddMeal>((event, emit) => services.addMeal(event.meal));

    on<Logout>((event, emit) {
      emit(InitState());
      services.logout();
    });
  }
}
