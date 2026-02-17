import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/app_colors.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> gridItems = [
      {
        'title': LangKeys.createWorkout.tr.capitalize.toString(),
        'icon': Icons.fitness_center,
        'bgColor': AppColors.backgroundLightGreen,
        'iconColor': AppColors.backgroundDarkGreen,
      },
      {
        'title': LangKeys.createMealPlan.tr.capitalize.toString(),
        'icon': Icons.restaurant_menu,
        'bgColor': AppColors.backgroundLightOrange,
        'iconColor': AppColors.backgroundDarkOrange,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: gridItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 items per row
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (context, index) {
        final item = gridItems[index];
        return GestureDetector(
          onTap: () {
           switch(index){
             case 0:
               Get.toNamed(AppRoutes.createEditWorkout);
             case 1:
               Get.toNamed(AppRoutes.createEditMealPlan);

           }
          },
          child: Container(
            decoration: BoxDecoration(
              color: item['bgColor'],
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item['icon'], color: item['iconColor'], size: 40),
                const SizedBox(height: 12),
                appText(
                  item['title'],
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
