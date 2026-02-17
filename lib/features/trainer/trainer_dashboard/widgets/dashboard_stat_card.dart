import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final int value;
  final Color backgroundColor;
  final Color progressColor;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  value: value / 100, // For now just a dummy ratio
                  strokeWidth: 6,
                  backgroundColor: AppColors.white.withValues(alpha: 0.6),
                  valueColor: AlwaysStoppedAnimation(progressColor),
                ),
              ),
              appText(
                value.toString(),
                color: progressColor,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
          const SizedBox(height: 8),
          appText(
            title,
            color: progressColor,
            fontWeight: FontWeight.w600,
            fontSize: 18
          ),
        ],
      ),
    );
  }
}
