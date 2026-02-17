import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:fitwnata_app/core/app_colors.dart';

class QuickActionItem extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final String title;
  final Color iconColor;
  final Color textColor;
  final VoidCallback onTap;

  const QuickActionItem({
    Key? key,
    required this.backgroundColor,
    required this.icon,
    required this.title,
    required this.iconColor,
    required this.textColor,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: iconColor),
            const SizedBox(height: 10),
            appText(title, color: textColor, fontSize: 16),
          ],
        ),
      ),
    );
  }
}
