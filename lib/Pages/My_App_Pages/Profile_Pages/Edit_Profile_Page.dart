import 'package:chef_app_project/Blocs/User_bloc/ProductBloc.dart';
import 'package:chef_app_project/Models/UserModel.dart';
import 'package:chef_app_project/Pages/Some%20Widget/FastesWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfilePage extends StatefulWidget {
  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  TextEditingController brandNameController = TextEditingController();

  TextEditingController minimumChargeController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();

  TextEditingController locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Usermodel user = context.read<ProductBloc>().user;
    return Scaffold(
      appBar: myAppBar(text: "Edit Profile"),
      body: Center(
        child: ListView(
          padding: EdgeInsets.all(24),
          children: [
            Column(
          spacing: 24,
              children: [
                Center(
                  child: editImageProvider(
                    image: user.imageNetWork != ""
                        ? NetworkImage(user.imageNetWork)
                        : AssetImage('assets/Pictures/avatarboy.png'),
                    onTap: () {},
                  ),
                ),
                inputTextField(controller: nameController, hintText: "Name"),
                inputTextField(controller: phoneController, hintText: "Phone"),
                inputTextField(
                  controller: brandNameController,
                  hintText: "Brand Name",
                ),
                inputTextField(
                  controller: minimumChargeController,
                  hintText: "Minimum Charge",
                ),
                inputTextField(
                  controller: descriptionController,
                  hintText: "Description",
                ),
                inputTextField(
                  controller: locationController,
                  hintText: "Location",
                ),
                SizedBox(height: 10),
                mainBottomPage(
                  buttonText: "Update",
                  onPressed: () {
                    context.read<ProductBloc>().user = Usermodel(
                      username: user.username,
                      password: user.password,
                      name: nameController.text,
                      phone: phoneController.text,
                      brandName: brandNameController.text,
                      minimumCharge: minimumChargeController.text,
                      description: descriptionController.text,
                      lacation: locationController.text,
                    );
                    setState(() {
                      nameController = TextEditingController();
                      phoneController = TextEditingController();
                      brandNameController = TextEditingController();
                      minimumChargeController = TextEditingController();
                      descriptionController = TextEditingController();
                      locationController = TextEditingController();
                    });
                    Future.delayed(Duration(milliseconds: 500) , () => Navigator.pop(context),);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
