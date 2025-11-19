import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductState.dart';
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:chef_app_project/Pages/My_App_Pages/Home_Pages/Add_Meal_Page.dart';
import 'package:chef_app_project/Pages/My_App_Pages/Home_Pages/Meal_Page_View.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<Productmodel> products = [];

  @override
  Widget build(BuildContext context) {
    context.read<ProductBloc>().add(
      GetUserProduct(LanguageCode: context.locale.languageCode),
    );
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 24),
        child: ListView(
          children: [
            mainBottomPage(
              buttonText: "Add Meal",
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddMealPage()),
                );
                setState(() {});
              },
            ),

            BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (products.isNotEmpty) {
                  return productsCard(products);
                } else {
                  print(state.toString());
                  if (state is LeadedProducts) {
                    products = state.Products;
                    return productsCard(state.Products);
                  } else if (state is Leading) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 140),
                        child: CircularProgressIndicator(color: Colors.orange),
                      ),
                    );
                  } else if (state is EmptyDataState) {
                    return errorCard(text: "The server hasn't any data ):");
                  } else if (state is NoEnternetState) {
                    return errorCard(text: "There isn't enternet ):");
                  } else if (state is ServerErrorState) {
                    return errorCard(text: "There's an error in the server ):");
                  } else if (state is ErorrState) {
                    return errorCard(
                      text:
                          "There is an error ):,\nwith massage :\n${state.error_massage}",
                    );
                  } else {
                    return errorCard(text: "There is an error ):");
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget productsCard(List<Productmodel> products) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: products.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MealPageView(mealIndex: index),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image(
                      height: 48,
                      width: 48,
                      image: (products[index].image.isEmpty
                          ? AssetImage('assets/Pictures/Defult_meal_pic.png')
                          : NetworkImage(products[index].image)),
                    ),
                  ),
                  SizedBox(
                    width: 183,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          products[index].name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          products[index].description,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          "${products[index].price.toString()} SY",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            //Delete button
            InkWell(
              onTap: () {
                setState(() {
                  context.read<ProductBloc>().add(
                    DeleteMealEvent(index: index),
                  );
                });
              },
              child: SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.cancel, color: Colors.redAccent, size: 48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget errorCard({required String text}) {
    return Card(child: Text(text, style: TextStyle(fontSize: 25)));
  }
}
