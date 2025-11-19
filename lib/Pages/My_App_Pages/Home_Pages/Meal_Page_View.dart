// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductState.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MealPageView extends StatelessWidget {
  int mealIndex;
  MealPageView({required this.mealIndex});
  Productmodel? meal;
  @override
  Widget build(BuildContext context) {
    if (meal == null) {
      context.read<ProductBloc>().add(
        GetOneMeal(
          mealIndex: mealIndex,
          languageCode: context.locale.languageCode,
        ),
      );
    } else if (meal!.id != mealIndex) {
      context.read<ProductBloc>().add(
        GetOneMeal(
          mealIndex: mealIndex,
          languageCode: context.locale.languageCode,
        ),
      );
    }
    return Scaffold(
      appBar: myAppBar(text: "View Meal"),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is LeadedMeal) {
            meal = state.meal;
            return ListView(
              children: [
                Column(
                  spacing: 24,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 24),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      width: 300,
                      height: 300,
                      child: Image(image: NetworkImage(meal!.image)),
                    ),

                    Text(
                      meal!.name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      meal!.description,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      meal!.category,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      meal!.price.toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            );
          }else{
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
