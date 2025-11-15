import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

TextField inputTextField({
  required TextEditingController controller,
  required String hintText,
  bool isDeigitsOnly = false,
}) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.orange, width: 2.5),
      ),
      labelText: hintText.tr(),
    ),
    keyboardType: (isDeigitsOnly ? TextInputType.number : TextInputType.text),
    inputFormatters: (isDeigitsOnly
        ? [FilteringTextInputFormatter.digitsOnly]
        : []),
    onSubmitted: (value) {},
  );
}

TextField inputTextFieldObscure({
  required TextEditingController controller,
  required String hintText,
  required bool obscureText,
  required void Function() onPressedIcon,
}) {
  return TextField(
    controller: controller,
    obscureText: obscureText,
    decoration: InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.orange, width: 2.5),
      ),
      labelText: hintText.tr(),
      suffixIcon: IconButton(
        icon: Icon(
          obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: Colors.orange.shade300,
        ),
        onPressed: onPressedIcon,
      ),
    ),
    onSubmitted: (value) {},
  );
}

InkWell mainBottomPage({
  required String buttonText,
  required void Function() onPressed,
}) {
  return InkWell(
    onTap: onPressed,
    child: Container(
      width: 327,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          buttonText.tr(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    ),
  );
}

void MySnackBar({
  required BuildContext context,
  required String text,
  bool errorsnackbar = false,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.orange.shade700,
      content: Text(
        text.tr(),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
        selectionColor: const Color.fromARGB(255, 227, 188, 129),
        softWrap: true,
      ),
    ),
  );
}

AppBar myAppBar({required String text}) {
  return AppBar(
    backgroundColor: Colors.orange,
    title: Text(
      text.tr(),
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
    ),
    iconTheme: IconThemeData(color: Colors.white),
  );
}

Container editImageProvider({
  required ImageProvider image,
  required void Function() onTap,
  double widthAndHeight = 150,
}) {
  return Container(
    width: widthAndHeight,
    height: widthAndHeight,
    decoration: BoxDecoration(image: DecorationImage(image: image)),
    padding: EdgeInsets.only(top: widthAndHeight - 39, left: widthAndHeight - 39),
    child: InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.deepOrange,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
        ),
        child: Icon(Icons.edit, color: Colors.white),
      ),
    ),
  );
}

