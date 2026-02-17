import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
Widget lineChartWidget({
  required String title,
  required List<String> labels,
  required List<FlSpot> spots,
  Color? dotLineColor,
  Color? barAreaColor,
}) {

  if (spots.isEmpty) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: AppColors.black,
            blurRadius: 4,
            offset: Offset(0, 0),
        ),],
      ),
      child: Center(
        child: appText(
          // LangKeys.noDataAvailable.tr,
          "No Data Found",
          color: Colors.grey,
        ),
      ),
    );
  }

  // Find maxY safely (fallback to 5 if all values are 0)
  final double maxYRaw = spots.map((e) => e.y).reduce((a, b) => a > b ? a : b);
  final double maxY = maxYRaw == 0 ? 5 : ((maxYRaw / 5).ceil() * 5).toDouble();
  const double minY = 0;

  return Container(
    padding: EdgeInsets.all(16),
    margin: EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.3),
          blurRadius: 4,
          offset: Offset(0, 0),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText("$title:", fontWeight: FontWeight.bold),
        SizedBox(height: Get.height/100*2),
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minY: minY,
              maxY: maxY,
              // Ensure labels line up correctly
              minX: 0,
              maxX: (spots.length - 1).toDouble(),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 5,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: AppColors.black,
                  strokeWidth: 1,
                ),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 50,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= labels.length) return SizedBox();

                      final label = labels[index];

                      if (label.contains('-')) {
                        final parts = label.split('-').map((e) => e.trim()).toList();
                        final start = parts.isNotEmpty ? parts.first.replaceAll(' ', '') : '';
                        final end = parts.length > 1 ? parts.last.replaceAll(' ', '') : '';

                        return Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              appText(start, fontSize: 10, color: AppColors.black,),
                              appText('-', fontSize: 10, color: AppColors.black,),
                              appText(end, fontSize: 10, color: AppColors.black,),
                            ],
                          ),
                        );
                      }

                      // Weekly
                      return Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: appText(
                          label,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                      );
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    interval: 5,
                    getTitlesWidget: (val, meta) {
                      if (val % 5 == 0 && val <= maxY) {
                        return appText(
                          val.toInt().toString(),
                          fontSize: 12,
                          color: AppColors.black,
                        );
                      }
                      return SizedBox();
                    },
                  ),
                ),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  color: dotLineColor??AppColors.appColor,
                  barWidth: 1.5,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                      radius: 4,
                      color: dotLineColor??AppColors.appColor,//change
                    ),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: barAreaColor??AppColors.appColor,//change
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
