import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoaderUtil {
  static void show() {
    if (!(Get.isDialogOpen ?? false)) {
      Get.dialog(
        barrierColor: Colors.transparent,
        Center(
          child: LoadingAnimationWidget.dotsTriangle(
            color: AppColors.appColor,
            size: 50,
          ),
        ),
        barrierDismissible: false,
      );
    }
  }

  static void hide() {
    if (Get.isDialogOpen ?? false) {
      Get.close(1);
    }
  }
}
