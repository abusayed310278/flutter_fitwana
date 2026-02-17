


import 'package:flutter/material.dart';
import 'package:get/get.dart';

void MySnackBar({required String title, required String message, required bool isError})
{
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: isError ? Colors.red.shade300 : Colors.green.shade400,
    colorText: Colors.white,
    duration: const Duration(seconds: 3),
    margin: const EdgeInsets.all(10),
  );
}
