


import 'package:flutter/material.dart';

Text appText(
    String text,
    {
      Color? color,
      double? fontSize,
      TextOverflow? overflowStyle,
      TextStyle? style,
      FontWeight? fontWeight = FontWeight.w500,
      TextDecoration? decoration = TextDecoration.none,
      String? fontFamily = "Poppins",
      TextDirection? textDirection =TextDirection.ltr,
      TextAlign? textAlign =TextAlign.left,
      int? maxLines =1,
      TextOverflow? overflow =TextOverflow.ellipsis,
      List<Shadow>? shadows

    }){
  return Text(
    text,
    style: style??TextStyle(color: color,fontSize: fontSize??12, overflow: overflowStyle,fontWeight: fontWeight,decoration: decoration,fontFamily: fontFamily,shadows: shadows),
    textDirection: textDirection,
    textAlign: textAlign,
    maxLines: maxLines,
    overflow: overflow,

  );
}