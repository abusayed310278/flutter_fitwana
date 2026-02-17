import 'package:flutter/material.dart';
import 'package:fitwnata_app/core/app_colors.dart';

class ClientProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0

  const ClientProgressBar({Key? key, required this.progress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: 5,
        backgroundColor: AppColors.backgroundLightGreen,
        valueColor: AlwaysStoppedAnimation<Color>(AppColors.backgroundDarkGreen),
      ),
    );
  }
}
