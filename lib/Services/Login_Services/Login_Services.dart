import 'package:chef_app_project/ErrorException.dart';
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:dio/dio.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:chef_app_project/Models/UserModel.dart';

class LoginServices {
  String url = "https://simple-chef-app.onrender.com/";
  late String Token;

  List<Productmodel> products = [];

  Dio dio = Dio();

  Future<bool> Login(Usermodel user) async {
    if (await InternetConnectionChecker.instance.hasConnection) {
      try {
        Response response = await dio.post(url + "login", data: user.toMap());

        if (response.statusCode! <= 299) {
          Token = response.data!["access_token"];
          return true;
        } else if (response.statusCode == 401) {
          throw IncorrectUsernameOrPasswordException();
        } else {
          throw ServerException();
        }
      } on ServerException catch (e) {
        print(e.toString());
        throw ServerException();
      } catch (e) {
        throw NonKnowErrorException(error_massage: e.toString());
      }
    } else {
      throw NoEnterNetException();
    }
  }

  Future<List<Productmodel>> GetProducts(String LanguageCode) async {
    if (products.isEmpty) {
      if (await InternetConnectionChecker.instance.hasConnection) {
        try {
          Response response = await dio.get(
            url + "products",
            options: Options(
              headers: {
                "Accept-Language": LanguageCode,
                "Authorization": "Bearer " + Token,
              },
            ),
          );
          if (response.statusCode! < 299) {
            List<dynamic> ProductsMaps = (response.data!['products']);
            for (Map<String, dynamic> M in ProductsMaps) {
              products.add(Productmodel.fromMap(M));
            }
            if (products.isNotEmpty) {
              return products;
            } else {
              throw EmptyDataException();
            }
          } else {
            if (response.statusCode! == 401) {
              throw NoAuthorizeException();
            }
            throw ServerException();
          }
        } on EmptyDataException {
          rethrow;
        } on NoAuthorizeException {
          rethrow;
        } on ServerException {
          rethrow;
        } catch (e) {
          throw NonKnowErrorException(error_massage: e.toString());
        }
      } else {
        throw NoEnterNetException();
      }
    }else{
      return products;
    }
  }

  void DeleteMeal (int index){
    List<Productmodel> newProducts = [];
    for(int i = 0 ; i < products.length ; i++){
      if(i != index){
        newProducts.add(products[i]);
      }
    }
    products = newProducts;
  }

  void addMeal(Productmodel meal){
    meal.id = products.length + 1;
    products.add(meal);
  } 

  void logout(){
    Token = "";
    products = [];
  }
}
