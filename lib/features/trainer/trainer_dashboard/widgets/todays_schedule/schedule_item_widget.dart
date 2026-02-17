import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/trainer_dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:intl/intl.dart';

class ScheduleItemWidget extends StatelessWidget {
  final TodaySchedule todaySchedule;
  const ScheduleItemWidget({super.key, required this.todaySchedule});

  @override
  Widget build(BuildContext context) {
    final user = todaySchedule.user;
    final userName = user?.name ?? "Unknown";
    final phoneNumber = user?.phone ?? "No contact number";
    final appointmentType = (todaySchedule.appointmentType ?? "N/A")
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty
        ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
        : '')
        .join(' ');
    final notes = todaySchedule.notes ?? "No notes available";
    final profilePic = user?.profilePhotoUrl;
    final scheduledAt = todaySchedule.scheduledAt;

    String formattedTime = "";
    try {
      if (scheduledAt != null && scheduledAt.isNotEmpty) {
        formattedTime = DateFormat("hh:mm a")
            .format(DateTime.parse(scheduledAt).toLocal());
      }
    } catch (_) {
      formattedTime = "Invalid time";
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.backgroundBlue1,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Image
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.kLightGreyColor.withOpacity(0.3),
            backgroundImage: (profilePic != null && profilePic.isNotEmpty)
                ? NetworkImage(profilePic)
                : null,
            child: (profilePic == null || profilePic.isEmpty)
                ? const Icon(Icons.person, color: AppColors.white, size: 24)
                : null,
          ),
          const SizedBox(width: 10),

          // Info Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name & Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: appText(
                        userName,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: AppColors.black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    appText(
                      formattedTime,
                      fontSize: 13,
                      color: AppColors.black,
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Phone
                Row(
                  children: [
                    const Icon(Icons.phone, color: AppColors.black, size: 18),
                    const SizedBox(width: 5),
                    Expanded(
                      child: appText(
                        phoneNumber,
                        fontSize: 13,
                        color: AppColors.black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Appointment Type
                Row(
                  children: [
                    const Icon(Icons.event_note,
                        color: AppColors.black, size: 18),
                    const SizedBox(width: 5),
                    Expanded(
                      child: appText(
                        appointmentType,
                        fontSize: 13,
                        color: AppColors.black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Notes
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.sticky_note_2,
                        color: AppColors.black, size: 18),
                    const SizedBox(width: 5),
                    Expanded(
                      child: appText(
                        notes,
                        fontSize: 13,
                        color: AppColors.black,
                      maxLines: 100
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
