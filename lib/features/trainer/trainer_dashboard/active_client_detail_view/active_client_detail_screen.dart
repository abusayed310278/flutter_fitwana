import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/bar_chart_widget.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_profile_widget.dart';
import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/components/line_chart_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/active_client_detail_view/controller/active_client_detail_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ActiveClientDetailScreen extends GetView<ActiveClientDetailController> {
  const ActiveClientDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Obx(() {
      if(controller.isLoading.value ==true){
        return Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),);
      }
      if(controller.activeClientDetailModel.value.data==null){
        return appText(controller.activeClientDetailModel.value.message.toString());
      }
      final activeClientData = controller.activeClientDetailModel.value.data!;
      return SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: context.height/100 *7,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  customProfileWidget(image: NetworkImage(activeClientData.avatar.toString()),height: 100,width: 100),
                  SizedBox(width: 6,),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
                      appText(activeClientData.name.toString().capitalize.toString(),fontSize: 18),
                      appText("${activeClientData.age==null?"":activeClientData.age.toString().capitalize}${activeClientData.age==null?"":" . "}${LangKeys.member.tr.capitalize.toString()} ${LangKeys.since.tr.toLowerCase().toString()} ${activeClientData.memberSince.toString().capitalize} ${activeClientData.goals==null?"":LangKeys.goals.tr.capitalize.toString()} ${activeClientData.goals==null?"":":"} ${activeClientData.goals!.map((g) => g.replaceAll('_', ' ').capitalize).join(', ')}",fontSize: 14,maxLines: 4),

                    ],),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(children: [
                Expanded(
                  child: appButton(
                    LangKeys.callClient.tr.capitalize.toString(),
                    prefixWidget: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Icon(Icons.call, color: AppColors.white),
                    ),
                    btnColor: AppColors.buttonColor,
                    fontSize: 18,
                    txtColor: AppColors.white,
                    onTap: () {
                      final phone = controller.activeClientDetailModel.value.data?.phone??'';

                      if (phone.isNotEmpty) {
                        _makePhoneCall(phone);
                      } else {
                        MySnackBar(title: 'No Number', message: 'Client phone number not available',isError: true);
                      }
                    },
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(child: appButton(LangKeys.message.tr.capitalize.toString(),prefixWidget: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.message,color: AppColors.appColor,),
                ),onTap: () {

                  print("what is the id of customer${controller.activeClients.value.id.toString()}");
                  Get.toNamed(AppRoutes.messageScreen,arguments:
                  {
                    "user_id":controller.activeClients.value.id.toString(),
                    "isCoach": true,
                  });
                },btnColor: AppColors.white,btnBoarder: Border.all(color: AppColors.appColor,width: 2)
                    ,padding: EdgeInsets.all(8),fontSize: 18,txtColor: AppColors.appColor)
                )
              ],),
            ),
            SizedBox(height: 10,),
            activeClientData.weight==null?SizedBox():  SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  activeClientData.weight.toString()=="null"?SizedBox(): Container(padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.kLightGreyColor,borderRadius: BorderRadius.circular(10),),
                    child:Column(
                    children: [
                      appText(LangKeys.weight.tr.capitalize.toString(),fontSize: 18),
                      appText("${((double.parse(activeClientData.weight.toString()) * 2.2046).toStringAsFixed(0))} lbs",fontSize: 18)
                    ],
                  ),),
                  SizedBox(width: 10,),
                  activeClientData.workoutCompletionRate.toString()=="null"?SizedBox(): Container(padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.kLightGreyColor,borderRadius: BorderRadius.circular(10),),
                    child:Column(
                      children: [
                        appText(LangKeys.completionRate.tr.capitalize.toString(),fontSize: 18),
                        appText("${activeClientData.workoutCompletionRate.toString()} %",fontSize: 18)
                      ],
                    ),)
                ],
              ),
            ),
            SizedBox(height: 10,),
            lineChartWidget(
              title: LangKeys.weightProgress.tr.capitalize.toString(),
              spots: activeClientData.weightLast5Months!
                  .asMap()
                  .entries
                  .map((entry) => FlSpot(entry.key.toDouble(), entry.value.weight!.toDouble()))
                  .toList(),

              labels: activeClientData.weightLast5Months!
                  .map((e) {
                final parts = e.month.toString().split(' ');
                if (parts.length == 2) {
                  return "${parts[0]}\n${parts[1]}"; // month on top, year below
                } else {
                  return e.month.toString(); // fallback in case of unexpected format
                }
              })
                  .toList(),),
            barChartWidget(
              values: activeClientData.workoutAdherence!
                  .map((e) => e.adherence!.toDouble())
                  .toList(),
                labels: activeClientData.workoutAdherence!
                    .map((e) => e.day.toString())
                    .toList(),)
          ],
        ),
      );
    }),);
  }
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      Get.snackbar('Error', 'Could not launch phone call');
    }
  }

}
