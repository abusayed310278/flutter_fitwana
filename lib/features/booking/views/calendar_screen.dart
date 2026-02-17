// lib/features/booking/views/calendar_screen.dart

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

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Use a key for the selected category for robust localization
  String _selectedCategoryKey = 'fitness_coaching';
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  String? _selectedTime;

  // Track which professional type is selected - now as a reactive variable
  final _isCoachSelected = true.obs; // true for coaches, false for nutritionists

  // Get the appointment controller
  final AppointmentController _appointmentController = Get.put(AppointmentController());
   TextEditingController _notesController =TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedTime = '11:30 AM'; // Pre-select a time for demo
    // Load coaches when the screen initializes
    _appointmentController.loadCoaches();
    _appointmentController.loadNutritionists();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actionsPadding: EdgeInsets.only(right: 10),
        actions: [chatButton(
         onTap: () => Get.toNamed(AppRoutes.clientChatListScreen,),
        )],
        title: Text(LangKeys.bookAppointment.tr, style: const TextStyle(
            color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        // Removed cart icon from AppBar to avoid design conflicts
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Obx(() {
          return Column(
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
              _SectionTitle(title: LangKeys.selectDate.tr),
              const SizedBox(height: 16),
              _buildCalendar(),
              const SizedBox(height: 24),
              _SectionTitle(title: LangKeys.chooseTime.tr),
              const SizedBox(height: 16),
              _buildTimeSlots(),
              const SizedBox(height: 24),
              _SectionTitle(title: LangKeys.addNote.tr),
              const SizedBox(height: 16),
              _buildNotesField(),
              const SizedBox(height: 32),
              _buildConfirmButton(),
            ],
          );
        }),
      ),
    );
  }

  // --- Widget Builders ---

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
                setState(() {
                  _isCoachSelected.value = true;
                });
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

                  return GestureDetector(
                    onTap: () {
                      if (_isCoachSelected.value) {
                        _appointmentController.selectCoach(professional);
                        // Load availability for the selected date if already selected
                        if (_selectedDay != null) {
                          _appointmentController.loadCoachAvailability(
                              professional.id);
                        }
                      } else {
                        _appointmentController.selectNutritionist(professional);
                        // Load availability for the selected date if already selected
                        if (_selectedDay != null) {
                          _appointmentController.loadNutritionistAvailability(
                              professional.id);
                        }
                      }
                      Navigator.of(context).pop();
                    },
                    child: Container(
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

  Widget _buildCalendar() {
    // Disable calendar if no professional selected

    if ((_appointmentController.selectedCoach.value == null) &&
        (_appointmentController.selectedNutritionist.value == null)) {
      return Container(
        height: 300,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.kBackgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'Please select a professional first',
          style: TextStyle(color: AppColors.kTextColorSecondary),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.kBackgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TableCalendar(
        locale: Get.locale?.toString(),
        focusedDay: _focusedDay,
        firstDay: DateTime.now().subtract(const Duration(days: 365)),
        lastDay: DateTime.now().add(const Duration(days: 365)),
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });

          _appointmentController.selectDate(selectedDay);

          if (_appointmentController.selectedCoach.value != null) {
            _appointmentController.loadCoachAvailability(
                _appointmentController.selectedCoach.value!.id);
          } else
          if (_appointmentController.selectedNutritionist.value != null) {
            _appointmentController.loadNutritionistAvailability(
                _appointmentController.selectedNutritionist.value!.id);
          }
        },
        headerStyle: HeaderStyle(
          titleCentered: true,
          titleTextStyle:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          formatButtonVisible: false,
          leftChevronIcon:
          const Icon(Icons.chevron_left, color: AppColors.kPrimaryColor),
          rightChevronIcon:
          const Icon(Icons.chevron_right, color: AppColors.kPrimaryColor),
          titleTextFormatter: (date, locale) =>
              DateFormat.yMMMM(locale).format(date),
        ),
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.kPrimaryColor),
          ),
          todayTextStyle: const TextStyle(color: AppColors.kPrimaryColor),
          selectedDecoration: const BoxDecoration(
            color: AppColors.kPrimaryColor,
            shape: BoxShape.circle,
          ),
          selectedTextStyle: const TextStyle(color: AppColors.white),
          defaultTextStyle: const TextStyle(color: AppColors.kTextColorPrimary),
          weekendTextStyle: const TextStyle(color: AppColors.kTextColorPrimary),
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekendStyle: TextStyle(fontWeight: FontWeight.w600),
          weekdayStyle: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }


  Widget _buildTimeSlots() {
    // Instead of wrapping everything in one Obx, we'll use GetBuilder for more specific updates
    return Obx(() {
      // If loading, show progress indicator
      if (_appointmentController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      // If no professional is selected, show message
      if ((_appointmentController.selectedCoach.value == null) &&
          (_appointmentController.selectedNutritionist.value == null)) {
        return const Center(
          child: Text(
            'Please select a professional first',
            style: TextStyle(color: AppColors.kTextColorSecondary),
          ),
        );
      }

      // If no date is selected, show message
      if (_selectedDay == null) {
        return const Center(
          child: Text(
            'Please select a date first',
            style: TextStyle(color: AppColors.kTextColorSecondary),
          ),
        );
      }

      // If no available time slots, show message
      if (_appointmentController.availableTimeSlots.isEmpty) {
        return const Center(
          child: Text(
            'No available time slots for this date',
            style: TextStyle(color: AppColors.kTextColorSecondary),
          ),
        );
      }

      // Display available time slots
      return Wrap(
        spacing: 12.0,
        runSpacing: 12.0,
        children: _appointmentController.availableTimeSlots.map((timeSlot) {
          final isSelected = _appointmentController.selectedTimeSlot.value
              ?.id == timeSlot.id;
          // Format time slot display (e.g., "9:00 AM - 10:00 AM")
          final startTime = DateFormat('h:mm a').format(timeSlot.startTime);
          final endTime = DateFormat('h:mm a').format(timeSlot.endTime);

          return GestureDetector(
            onTap: timeSlot.isAvailable
                ? () {
              _appointmentController.selectTimeSlot(timeSlot);
              // Also update the simple time string for display
              setState(() {
                _selectedTime = '$startTime - $endTime';
              });
            }
                : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.kPrimaryColor
                    : (timeSlot.isAvailable ? Colors.white : Colors.grey
                    .shade300),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? AppColors.kPrimaryColor
                      : (timeSlot.isAvailable ? Colors.grey.shade300 : Colors
                      .grey.shade400),
                ),
              ),
              child: Text(
                '$startTime - $endTime',
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : (timeSlot.isAvailable ? AppColors.kTextColorPrimary : Colors.grey
                      .shade500),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildNotesField() {
    final focusNode = FocusNode();

    return TextField(
      controller: _notesController,
      focusNode: focusNode,
      maxLines: 4,
      onTapOutside: (event) {
        // Unfocus when tapped outside
        FocusScope.of(Get.context!).unfocus();
      },
      decoration: InputDecoration(
        hintText: LangKeys.shareGoalsHint.tr,
        hintStyle: const TextStyle(color: AppColors.kTextColorSecondary),
        filled: true,
        fillColor: AppColors.kBackgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) {
        _appointmentController.setNotes(value);
      },
    );
  }

  Widget _buildConfirmButton() {
    return Obx(() =>
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _appointmentController.isLoading.value
                ? null
                : () async {
              // Validate selections
              if ((_appointmentController.selectedCoach.value == null) &&
                  (_appointmentController.selectedNutritionist.value == null)) {
                Get.snackbar(
                  'Error',
                  'Please select a professional',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              if (_selectedDay == null) {
                Get.snackbar(
                  'Error',
                  'Please select a date',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              if (_selectedTime == null) {
                Get.snackbar(
                  'Error',
                  'Please select a time',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              // Set the appointment type in the controller
              _appointmentController.setAppointmentType(_selectedCategoryKey);

              // Book the appointment
              final success = await _appointmentController.bookAppointment();
              if (success) {
                Get.snackbar(
                  'Success',
                  'Appointment booked successfully!',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
                _notesController.text='';
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.kPrimaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: _appointmentController.isLoading.value
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                  color: Colors.white, strokeWidth: 2),
            )
                : Text(LangKeys.confirmAppointment.tr, style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ));
  }
}

// --- Custom Helper Widgets ---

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
