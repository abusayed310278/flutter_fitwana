import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/trainer_dashboard_model.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/todays_schedule/schedule_item_widget.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:get/get.dart';

class TodaysScheduleWidget extends StatelessWidget {
 final  List<TodaySchedule>  todaySchedule;
  const TodaysScheduleWidget({super.key, required this.todaySchedule});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText(
          LangKeys.todaysSchedule.tr.capitalize.toString(),
          fontSize: 24,
          color: AppColors.black,
        ),
        const SizedBox(height: 5),

        SingleChildScrollView(
          child: Column(
            children: List.generate(todaySchedule.length, (index) {
              final value = todaySchedule![index];
              return  ScheduleItemWidget(todaySchedule: value,);
            }),
          ),
        )
      ],
    );
  }
}
