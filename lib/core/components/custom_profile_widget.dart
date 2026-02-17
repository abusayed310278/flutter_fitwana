import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget customProfileWidget(
    {
      bool isUpdate = false,
      bool isUpload = false,
      void Function()? onTap,
      void Function()? onTapUpload,
      void Function()? onTapUpdate,
      Color? bgColor,
      double? height,
      double? width,
      required ImageProvider<Object> image,
      BlendMode? colorBlendMode,

    }
    ) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      InkWell(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(1000), // Fixed here
          child: Material(
            color: bgColor ?? AppColors.kPrimaryColor,
            child: Image(
              image: image,
              height: height ?? 50,
              width: width ?? 50,
              colorBlendMode: colorBlendMode,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      if (isUpload)
        Positioned(
          bottom: -15,
          left: -15,
          child: InkWell(
            onTap: onTapUpload,

            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add, color: AppColors.appColor, size: 16),
            ),
          ),
        ),
      if (isUpdate)
        Positioned(
          bottom: -15,
          right: -15,
          child: InkWell(
            onTap: onTapUpdate,

            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.edit, color: AppColors.appColor),
            ),
          ),
        ),
    ],
  );

}