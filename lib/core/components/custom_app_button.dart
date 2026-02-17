import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



Widget appButton(
    String? btnText,
    {void Function()? onTap,
      bool? setSize,
    Color? btnColor,
    Color? txtColor,
      double height = 40,
      double width = 100,
    BoxShape btnShape = BoxShape.rectangle,
    BorderRadius? btnRadius,
    BoxBorder? btnBoarder,
      double? fontSize,
      String? fontFamily,
      EdgeInsetsGeometry? margin,
      EdgeInsetsGeometry? padding,
      Widget prefixWidget =const SizedBox(),
      Widget suffixWidget =const SizedBox(),
    }) {
  return setSize==true?InkWell(
    onTap: onTap,
    borderRadius: btnRadius??BorderRadius.all(Radius.circular(10)),
    child: Container(
      height: (Get.height/100 )* (height/Get.height *100),
      width: Get.width/100 * (width/Get.width *100),
      alignment: Alignment.center,
      margin:margin,
      padding: padding,
      decoration: BoxDecoration(
        color: btnColor??AppColors.appColor,
        shape: btnShape,
        borderRadius: btnRadius??BorderRadius.all(Radius.circular(10)),
        border: btnBoarder,
      ),
      child: appText(btnText ?? "", color: txtColor??AppColors.black,fontSize: fontSize,fontFamily: fontFamily),
    ),
  ): InkWell(
    onTap: onTap,
    borderRadius: btnRadius??BorderRadius.all(Radius.circular(10)),
    child: Container(
      alignment: Alignment.center,
      margin:margin,
      padding: padding??EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: btnColor??AppColors.appColor,
        shape: btnShape,
        borderRadius: btnRadius??BorderRadius.all(Radius.circular(10)),
        border: btnBoarder,
      ),
      child: Row( mainAxisSize: MainAxisSize.min,crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          prefixWidget,
          appText(btnText ?? "", color: txtColor??AppColors.black,fontSize: fontSize,fontFamily: fontFamily),
          suffixWidget,

        ],
      ),
    ),
  );
}
