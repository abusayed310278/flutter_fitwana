import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDatePicker {
  Future<DateTime?> selectDate(BuildContext context,{
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,

  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,

      initialDate: initialDate, // Default starting date
      firstDate: firstDate,   // Earliest date selectable
      lastDate: lastDate,    // Latest date selectable
      helpText: 'Select a date',   // Optional: Text at the top of the picker
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.appColor, // Header background color
              onPrimary: AppColors.white, // Header text color
              onSurface: AppColors.black, // Body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.appColor, // Button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    // Return `null` if no date was picked, otherwise return the picked date
    return picked;
  }
}
