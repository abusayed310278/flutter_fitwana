
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/messaging/widgets/chat_button_widget.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:fitwnata_app/features/booking/controllers/appointment_controller.dart';
import 'package:fitwnata_app/features/booking/models/appointment_models.dart';

class GuestCalendarScreen extends StatefulWidget {
  const GuestCalendarScreen({super.key});

  @override
  State<GuestCalendarScreen> createState() => _GuestCalendarScreenState();
}

class _GuestCalendarScreenState extends State<GuestCalendarScreen> {
  // ---------------------------------------------------------
  final AppointmentController _appointmentController = Get.put(AppointmentController());
  TextEditingController _notesController =TextEditingController();
  final _isCoachSelected = true.obs; // true for coaches, false for nutritionists

  Widget _guestLockMessage({required String title}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Icon(Icons.lock_outline, size: 32, color: AppColors.kPrimaryColor),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style:  TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.kLightGreyColor,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => Get.toNamed(AppRoutes.login),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.kPrimaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Continue to Login"),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actionsPadding: EdgeInsets.only(right: 10),
        title: Text(LangKeys.bookAppointment.tr, style: const TextStyle(
            color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        // Removed cart icon from AppBar to avoid design conflicts
      ),
      body: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Replaced category filters with Fitness Coach & Nutritionist tabs
              _buildProfessionalTypeTabs(),
              const SizedBox(height: 16), // Reduced from 24 to 16
              // Replaced Obx with a simple widget that updates with setState
              _SectionTitle(
                title: _isCoachSelected.value
                    ? LangKeys.chooseCoach.tr
                    : LangKeys.chooseNutritionist.tr,
              ),
              const SizedBox(height: 12), // Reduced from 16 to 12

              _buildExpertSelector(),
              const SizedBox(height: 12), // Reduced from 24 to 12
              Spacer(),
              _buildConfirmButton(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: (){
          Get.toNamed(AppRoutes.login);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.kPrimaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child:  Text("Continue Login", style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildExpertSelector() {
    return Container(
      padding: const EdgeInsets.all(12), // Reduced from 16 to 12
      decoration: BoxDecoration(
        color: AppColors.kBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildProfessionalDropdown(),
        ],
      ),
    );
  }
  Widget _buildProfessionalDropdown() {
    return Obx(() {
      if (_appointmentController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final professionals = _isCoachSelected.value
          ? _appointmentController.coaches
          : _appointmentController.nutritionists;

      if (professionals.isEmpty) {
        return const Center(child: Text('No professionals available'));
      }

      // check if a professional has been chosen
      final selectedProfessional = _isCoachSelected.value
          ? _appointmentController.selectedCoach.value
          : _appointmentController.selectedNutritionist.value;

      // If none is selected yet → show placeholder row
      if (selectedProfessional == null) {
        return GestureDetector(
          onTap: () {
            _showProfessionalSelectionDialog();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                const Icon(Icons.person_outline, color: AppColors.kTextColorSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _isCoachSelected.value
                        ? "Choose Coach"
                        : "Choose Nutritionist",
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.kTextColorSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                    Icons.keyboard_arrow_down, color: AppColors.kTextColorSecondary),
              ],
            ),
          ),
        );
      }

      // Otherwise → show selected professional
      String professionalType =
      _isCoachSelected.value ? 'Fitness Coach' : 'Nutritionist';

      return GestureDetector(
        onTap: () {
          _showProfessionalSelectionDialog();
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: selectedProfessional.profilePhotoUrl != null &&
                  selectedProfessional.profilePhotoUrl!.isNotEmpty
                  ? NetworkImage(selectedProfessional.profilePhotoUrl!)
                  : null,
              child: (selectedProfessional.profilePhotoUrl == null ||
                  selectedProfessional.profilePhotoUrl!.isEmpty)
                  ? const Icon(Icons.person, color: Colors.white)
                  : null,
              backgroundColor:
              (selectedProfessional.profilePhotoUrl == null ||
                  selectedProfessional.profilePhotoUrl!.isEmpty)
                  ? AppColors.kPrimaryColor
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(selectedProfessional.fullName,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('${selectedProfessional
                      .displayTitle} ($professionalType)',
                      style: const TextStyle(color: AppColors.kTextColorSecondary)),
                ],
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: AppColors.kTextColorSecondary),
          ],
        ),
      );
    });
  }
  void _showProfessionalSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Obx(() {
          // Get the appropriate list based on selection
          final professionals = _isCoachSelected.value
              ? _appointmentController.coaches
              : _appointmentController.nutritionists;

          final professionalsToShow = <Map<String, dynamic>>[];

          // Add professionals with type identifier
          for (var professional in professionals) {
            final type = _isCoachSelected.value
                ? 'fitness coach'
                : 'nutritionist';
            final isSelected = _isCoachSelected.value
                ? _appointmentController.selectedCoach.value?.id ==
                professional.id
                : _appointmentController.selectedNutritionist.value?.id ==
                professional.id;

            professionalsToShow.add({
              'professional': professional,
              'type': type,
              'isSelected': isSelected,
            });
          }

          return AlertDialog(
            backgroundColor: AppColors.white,
            title: Text(_isCoachSelected.value
                ? 'Select a Fitness Coach'
                : 'Select a Nutritionist'),
            content: SizedBox(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: professionalsToShow.length,
                itemBuilder: (context, index) {
                  final professionalData = professionalsToShow[index];
                  final professional = professionalData['professional'] as Coach;
                  final type = professionalData['type'] as String;
                  final isSelected = professionalData['isSelected'] as bool;

                  return Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.kPrimaryColor.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? AppColors.kPrimaryColor : Colors.grey
                            .shade300,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: professional.profilePhotoUrl !=
                              null && professional.profilePhotoUrl!.isNotEmpty
                              ? NetworkImage(professional.profilePhotoUrl!)
                              : null,
                          onBackgroundImageError: (professional
                              .profilePhotoUrl != null &&
                              professional.profilePhotoUrl!.isNotEmpty)
                              ? (exception, stackTrace) {
                            // Handle network image error
                          }
                              : null,
                          child: professional.profilePhotoUrl == null ||
                              professional.profilePhotoUrl!.isEmpty
                              ? const Icon(Icons.person, size: 20)
                              : null,
                          backgroundColor: professional.profilePhotoUrl ==
                              null || professional.profilePhotoUrl!.isEmpty
                              ? AppColors.kPrimaryColor
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                professional.fullName,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${professional.displayTitle} (${type
                                    .capitalizeFirst})',
                                style: const TextStyle(
                                    color: AppColors.kTextColorSecondary, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isSelected ? Icons.check_circle : Icons
                              .circle_outlined,
                          color: isSelected
                              ? AppColors.kPrimaryColor
                              : AppColors.kTextColorSecondary,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: appText(LangKeys.cancel.tr.capitalize.toString(),color: AppColors.kTextColorPrimary),
              ),
            ],
          );
        });
      },
    );
  }

  Widget _buildProfessionalTypeTabs() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.kBackgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                _isCoachSelected.value = true;

                // Clear any previously selected nutritionist
                _appointmentController.selectNutritionist(null);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: _isCoachSelected.value ? AppColors.kPrimaryColor : Colors
                      .transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Fitness Coach',
                    style: TextStyle(
                      color: _isCoachSelected.value
                          ? Colors.white
                          : AppColors.kTextColorPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isCoachSelected.value = false;
                });
                // Clear any previously selected coach
                _appointmentController.selectCoach(null);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: !_isCoachSelected.value ? AppColors.kPrimaryColor : Colors
                      .transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Nutritionist',
                    style: TextStyle(
                      color: !_isCoachSelected.value
                          ? Colors.white
                          : AppColors.kTextColorPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.kTextColorPrimary),
    );
  }
}