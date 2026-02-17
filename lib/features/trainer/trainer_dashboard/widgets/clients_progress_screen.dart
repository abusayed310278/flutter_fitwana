import 'package:fitwnata_app/core/components/custom_profile_widget.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/trainer_dashboard_model.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/client_progress_bar.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/app_colors.dart';

class ClientsProgressScreen extends StatelessWidget {
  final List<ActiveClients> clients;



  ClientsProgressScreen({super.key, required this.clients});

  @override
  Widget build(BuildContext context) {
    return Container(width: context.width,
      child: SingleChildScrollView(

        scrollDirection: Axis.horizontal,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(clients.length, (index) {
            final client = clients[index];
            return Container(
              width: 220,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.backgroundBlue1,
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(onTap: () {
                Get.toNamed(AppRoutes.activeClientDetail,arguments: client);
              },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.spaceBetween
                    , children: [
                      customProfileWidget(image: client.profilePhotoUrl==null?AssetImage(client.profilePhotoUrl.toString()):NetworkImage(client.profilePhotoUrl.toString())),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            appText(client.name.toString(),
                                color: AppColors.black, fontSize: 16),
                            Row(
                              children: [
                                appText("${LangKeys.status.tr.capitalize}: ",
                                    color: AppColors.black),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 3, horizontal: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.backgroundLightGreen,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: appText(
                                      client.status
                                          .toString()
                                          .capitalizeFirst!,
                                      color: AppColors.backgroundMildGreen),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios,color: AppColors.iconColor,)
                    ]),
                    const SizedBox(height: 10),
                    // ClientProgressBar(progress: 0.5),
                    // const SizedBox(height: 5),
                    // appText(
                    //   "${( client.
                    //       .toString(). * 100).toInt()}% ${LangKeys.complete.tr.capitalize.toString()}",
                    //   color: AppColors.black,
                    // )
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
