import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Blocs/User_bloc/ProductEvent.dart';
import 'package:chef_app_project/Models/ProductModel.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddMealPage extends StatefulWidget {
  @override
  State<AddMealPage> createState() => _AddMealPageState();
}

class _AddMealPageState extends State<AddMealPage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController priceCntroller = TextEditingController();

  TextEditingController descriptionController = TextEditingController();
  String? categoryValue;
  String? numberOrQuitityValue = "Number";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(text: "Add Meal"),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ListView(
            children: [
              Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Edit Picture
                  editImageProvider(
                    image: AssetImage('assets/Pictures/avatarboy.png'),
                    onTap: () {},
                  ),
                  inputTextField(controller: nameController, hintText: "Name"),
                  inputTextField(
                    controller: priceCntroller,
                    hintText: "Price",
                    isDeigitsOnly: true,
                  ),
                  DropdownButtonFormField<String>(
                    value: categoryValue,
                    decoration: InputDecoration(
                      labelText: "Category".tr(),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                    ),
                    icon: Icon(Icons.keyboard_arrow_down_rounded),
                    items: ["Main Course".tr(), "Salad".tr(), "Dessert".tr()]
                        .map((cat) {
                          return DropdownMenuItem(value: cat, child: Text(cat));
                        })
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        categoryValue = value;
                      });
                    },
                  ),
                  inputTextField(
                    controller: descriptionController,
                    hintText: "Description",
                  ),
                  doubleRadio(firstValue: "Number", secondValue: "Quantity"),
                  mainBottomPage(
                    buttonText: "Add Meal",
                    onPressed: () {
                      if (nameController.text.isEmpty) {
                        MySnackBar(
                          context: context,
                          text: "Please enter the name of meal",
                        );
                      } else if (priceCntroller.text.isEmpty ||
                          priceCntroller.text == "0") {
                        MySnackBar(
                          context: context,
                          text: "Please enter the price of meal",
                        );
                      } else if (categoryValue == null) {
                        MySnackBar(
                          context: context,
                          text: "Please enter the category of meal",
                        );
                      } else {
                        context.read<ProductBloc>().add(
                          AddMeal(
                            meal: Productmodel(
                              name: nameController.text,
                              id: 999,
                              description: descriptionController.text,
                              price: double.parse(priceCntroller.text),
                              category: categoryValue!,
                              image: "",
                            ),
                          ),
                        );
                        setState(() {
                          nameController = TextEditingController();
                          priceCntroller = TextEditingController();
                          descriptionController = TextEditingController();
                          categoryValue = null;
                          numberOrQuitityValue = "Number";
                        });
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Row doubleRadio({required String firstValue, required String secondValue}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [myRadio("Number"), myRadio("Quantity")],
    );
  }

  Row myRadio(String value) {
    return Row(
      children: [
        Radio(
          value: value,
          groupValue: numberOrQuitityValue,
          onChanged: (value) {
            setState(() {
              numberOrQuitityValue = value!;
            });
          },
        ),
        Text(value.tr()),
      ],
    );
  }
}
