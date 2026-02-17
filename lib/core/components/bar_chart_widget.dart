import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


Widget barChartWidget({
  required List<double> values,
  required List<String> labels,
}) {
  final maxVal = values.isNotEmpty ? values.reduce((a, b) => a > b ? a : b) : 1;

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 18),
    child: Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
          color: AppColors.black.withValues(alpha: 0.3),
          blurRadius: 4,
          offset: Offset(0, 0),
        ),],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appText(
            LangKeys.workoutAdherence.tr.capitalize.toString(),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          SizedBox(height: Get.height / 100 * 2),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: maxVal + (maxVal * 0.2),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  verticalInterval: 1,
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: AppColors.kLightGreyColor.withOpacity(0.2),
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    );
                  },
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) => appText(
                        value.toInt().toString(),
                        fontSize: 12,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        // final labels = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                        if (value.toInt() < labels.length) {
                          return appText(
                            labels[value.toInt()],
                            fontSize: 12,
                            color: AppColors.black,
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                barGroups: values.asMap().entries.map((entry) {
                  final index = entry.key;
                  final val = entry.value;
                  return BarChartGroupData(
                    x: index,
                    barRods: [BarChartRodData(
                      toY: val,
                      color: AppColors.kLightGreyColor,
                      width: 18,
                      borderRadius: BorderRadius.circular(4),
                    ),],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


// Widget barChartWidget({
//   // required List<String> labels,
//   required List<double> values,
// }){
//   return Padding(
//     padding: EdgeInsets.symmetric(horizontal: 18),
//     child: Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.shadowColor,
//             blurRadius: 4,
//             offset: Offset(0, 0),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           appText(
//             "${Lang.task.tr} ${Lang.completion.tr}:",
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//           SizedBox(height: Get.height/100*2),
//           SizedBox(
//             height: 200,
//             child: BarChart(
//               BarChartData(
//                 gridData: FlGridData(
//                   show: true,
//                   drawVerticalLine: true,
//                   verticalInterval: 1, // one line per day index
//                   getDrawingVerticalLine: (value) {
//                     return FlLine(
//                       color: AppColors.txtColorGray,
//                       strokeWidth: 1,
//                       dashArray: [4, 4],
//                     );
//                   },
//                 ),
//                 borderData: FlBorderData(show: false),
//                 titlesData: FlTitlesData(
//                   leftTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       reservedSize: 28,
//                       getTitlesWidget: (value, meta) {
//                         return appText(
//                           value.toInt().toString(),
//                             fontSize: 12,
//                           color: AppColors.txtColorGray,
//                         );
//                       },
//                     ),
//                   ),
//                   rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                   topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                   bottomTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       getTitlesWidget: (value, meta) {
//                         final labels = ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
//                         if (value.toInt() < labels.length) {
//                           return appText(
//                             labels[value.toInt()],
//                             fontSize: 12,
//                             color: AppColors.txtColorGray,
//                           );
//                         }
//                         return SizedBox.shrink();
//                       },
//                     ),
//                   ),
//                 ),
//                 barGroups: values.asMap().entries.map((entry) {
//                   final index = entry.key;
//                   final val = entry.value;
//                   return BarChartGroupData(
//                     x: index,
//                     barRods: [
//                       BarChartRodData(
//                         toY: val,
//                         color: AppColors.primaryAppColor,
//                         width: 18,
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                     ],
//                   );
//                 }).toList(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
