import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';


Widget chatButton({void Function()? onTap}){
  return InkWell(
      onTap: onTap,
      child: Container(padding: EdgeInsets.all(7),decoration: BoxDecoration(border: Border.all(color: AppColors.appColor,width: 2),shape: BoxShape.circle),child: Icon(Icons.chat_outlined,color: AppColors.iconColor,)));
}

