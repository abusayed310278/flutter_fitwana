

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';


/// ```dart
///prefixIcon: Padding(
///   padding: const EdgeInsets.only(left: 15, right: 10),
///   child: Icon(Icons.email, color: AppColors.appColor),
/// )
/// ```

Widget textFormField(
{
 required TextEditingController controller,
 required void Function(String)? onChanged,

  Widget? prefixIcon,
  Widget? suffixIcon,
  Color? prefixColor,
  Color? cursorColor,
  Color? suffixColor,
  String? hintText,
  RxBool? obscureText,
  bool isPasswordField = false,
  bool readOnly= false,
  int maxLines = 1,
  int minLines = 1,
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  List<TextInputFormatter>? inputFormatters,
  FocusNode? focusNode,
  String? Function(String?)? validator
}
){
  return TextFormField(
    initialValue: controller.text,
    onChanged: onChanged,
    validator: validator,
    cursorColor: cursorColor??AppColors.appColor,
    obscureText: isPasswordField==false?false:obscureText!.value,
    maxLines: maxLines,
    minLines: minLines,
    keyboardType: keyboardType??TextInputType.text,
    textInputAction: textInputAction??TextInputAction.done,
    inputFormatters: inputFormatters,
    readOnly: readOnly,
    focusNode: focusNode,
    decoration: InputDecoration(
      prefixIcon: prefixIcon??Padding(
        padding: const EdgeInsets.only(left: 15,right: 10),
        child: Icon(Icons.email,color: prefixColor??AppColors.appColor,),
      ),
      suffixIcon: isPasswordField==true? InkWell(
        onTap: () {
          obscureText!.value = !obscureText.value;
        },
        child: Padding(
          padding: const EdgeInsets.only(left: 15,right: 15),
          child: Icon(obscureText!.value==true?Icons.visibility_off:Icons.visibility,color: suffixColor??AppColors.appColor,),
        ),
      ):SizedBox(),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      enabledBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      filled: true,
      fillColor: AppColors.white,
      hintText: hintText??"johndoe@gmail.com",
      hintStyle:  TextStyle(color: AppColors.kLightGreyColor),




    ),

  );
}

Widget nameTextFormField(
    {
      required TextEditingController controller,
      required void Function(String)? onChanged,

      Widget? prefixIcon,
      Widget? suffixIcon,
      Color? prefixColor,
      Color? cursorColor,
      Color? suffixColor,
      String? hintText,
      RxBool? obscureText,
      bool isPasswordField = false,
      bool readOnly= false,
      int maxLines = 1,
      int minLines = 1,
      TextInputType? keyboardType,
      TextInputAction? textInputAction,
      List<TextInputFormatter>? inputFormatters,
      FocusNode? focusNode,
      String? Function(String?)? validator
    }
    ){
  return TextFormField(
    initialValue: controller.text,
    onChanged: onChanged,
    validator: validator,
    cursorColor: cursorColor??AppColors.appColor,
    obscureText: isPasswordField==false?false:obscureText!.value,
    maxLines: maxLines,
    minLines: minLines,
    keyboardType: keyboardType??TextInputType.text,
    textInputAction: textInputAction??TextInputAction.done,
    inputFormatters: inputFormatters,
    readOnly: readOnly,
    focusNode: focusNode,
    decoration: InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      enabledBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color: Colors.transparent)),
      filled: true,
      fillColor: AppColors.white,
      hintText: hintText??"write hint here",
      hintStyle:  TextStyle(color: AppColors.kLightGreyColor),




    ),

  );
}