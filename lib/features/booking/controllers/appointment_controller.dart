import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fitwnata_app/features/booking/models/appointment_models.dart';
import 'package:fitwnata_app/features/booking/services/appointment_service.dart';
import 'package:fitwnata_app/core/models/api_response.dart';
import 'package:fitwnata_app/services/storage_service.dart';

class AppointmentController extends GetxController {
  final AppointmentService _appointmentService = AppointmentService();
  final StorageService _storageService = StorageService.instance;
  final selectedDay = DateTime.now().obs;
  final focusedDay = DateTime.now().obs;
  // Observable variables
  final isLoading = false.obs;
  final coaches = <Coach>[].obs;
  final nutritionists = <Coach>[].obs;
  final professionals = <ProfessionalAvailability>[].obs;
  final selectedCoach = Rxn<Coach>();
  final selectedNutritionist = Rxn<Coach>();
  final selectedProfessional = Rxn<ProfessionalAvailability>();
  final selectedDate = DateTime.now().obs;
  final selectedTimeSlot = Rxn<TimeSlot>();
  final availableTimeSlots = <TimeSlot>[].obs;
  final upcomingAppointments = <Appointment>[].obs;
  final appointmentHistory = <Appointment>[].obs;
  final allAppointments = <Appointment>[].obs;
  final notes = ''.obs;
  final appointmentType = 'fitness_consultation'.obs;
  
  // Pagination variables
  final allAppointmentsPagination = Rxn<AppointmentPagination>();
  final upcomingAppointmentsPagination = Rxn<AppointmentPagination>();
  final appointmentHistoryPagination = Rxn<AppointmentPagination>();

  @override
  void onInit() {
    super.onInit();
    loadCoaches();
  }

  /// Load available coaches
  Future<void> loadCoaches() async {
    try {
      isLoading.value = true;
      print('Loading coaches...'); // Debug log
      final coachList = await _appointmentService.getCoaches();
      print('Received ${coachList.length} coaches'); // Debug log
      coaches.value = coachList;
      print('Coaches updated in controller'); // Debug log
    } catch (e) {
      print('Error in loadCoaches: $e'); // Debug log
      if (e is ApiException) {
        if (e.statusCode == 401 || e.message.toLowerCase().contains('unauthenticated')) {
          return;
        }
      }
      // Suppress error snackbar for initial load failures.
    } finally {
      isLoading.value = false;
    }
  }

  /// Load available nutritionists
  Future<void> loadNutritionists() async {
    try {
      isLoading.value = true;
      final nutritionistList = await _appointmentService.getNutritionists();
      nutritionists.value = nutritionistList;
    } catch (e) {
      if (e is ApiException &&
          (e.statusCode == 401 || e.message.toLowerCase().contains('unauthenticated'))) {
        return;
      }
      print('Error in loadNutritionists: $e'); // Debug log
      // Suppress error snackbar for initial load failures.
    } finally {
      isLoading.value = false;
    }
  }

  /// Load all professionals
  Future<void> loadProfessionals() async {
    try {
      isLoading.value = true;
      final professionalList = await _appointmentService.getProfessionals();
      professionals.value = professionalList;
    } catch (e) {
      if (e is ApiException &&
          (e.statusCode == 401 || e.message.toLowerCase().contains('unauthenticated'))) {
        return;
      }
      Get.snackbar(
        'Error',
        'Failed to load professionals: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Select a coach
  void selectCoach(Coach? coach) {
    selectedCoach.value = coach;
    selectedNutritionist.value = null;
    selectedProfessional.value = null;
    selectedTimeSlot.value = null;
    // Load coach availability if a date is already selected and coach is not null
    if (coach != null && selectedDate.value != null) {
      loadCoachAvailability(coach.id);
    }
  }

  /// Select a nutritionist
  void selectNutritionist(Coach? nutritionist) {
    selectedNutritionist.value = nutritionist;
    selectedCoach.value = null;
    selectedProfessional.value = null;
    selectedTimeSlot.value = null;
    // Load nutritionist availability if a date is already selected and nutritionist is not null
    if (nutritionist != null && selectedDate.value != null) {
      loadNutritionistAvailability(nutritionist.id);
    }
  }

  /// Select a professional
  void selectProfessional(ProfessionalAvailability professional) {
    selectedProfessional.value = professional;
    selectedCoach.value = null;
    selectedNutritionist.value = null;
    selectedTimeSlot.value = null;
    // Set the appropriate type based on professional
    if (professional.type == 'coach') {
      // Find the coach in our coaches list
      final coach = coaches.firstWhereOrNull((c) => c.id == professional.id);
      if (coach != null) {
        selectedCoach.value = coach;
      }
    } else if (professional.type == 'nutritionist') {
      // Find the nutritionist in our nutritionists list
      final nutritionist = nutritionists.firstWhereOrNull((n) => n.id == professional.id);
      if (nutritionist != null) {
        selectedNutritionist.value = nutritionist;
      }
    }
  }

  /// Load coach availability
  Future<void> loadCoachAvailability(String coachId) async {
    try {
      isLoading.value = true;
      final availabilities = await _appointmentService.getCoachAvailability(coachId);
      // Convert availabilities to time slots based on selected date
      final timeSlots = _convertAvailabilitiesToTimeSlots(availabilities, selectedDate.value);
      availableTimeSlots.value = timeSlots;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load coach availability: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load nutritionist availability
  Future<void> loadNutritionistAvailability(String nutritionistId) async {
    try {
      isLoading.value = true;
      final availabilities = await _appointmentService.getCoachAvailability(nutritionistId);
      // Convert availabilities to time slots based on selected date
      final timeSlots = _convertAvailabilitiesToTimeSlots(availabilities, selectedDate.value);
      availableTimeSlots.value = timeSlots;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load nutritionist availability: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
  List<DateTime> getBlockedDatesForNutritionist(String nutritionistId) {
    final blockedDates = <DateTime>[];

    try {
      final nutritionist = nutritionists.firstWhereOrNull((n) => n.id == nutritionistId);
      if (nutritionist != null && nutritionist.availabilities != null) {
        for (var availability in nutritionist.availabilities!) {
          if (availability['is_blocked'] == true && availability['blocked_date'] != null) {
            try {
              final blockedDate = DateTime.parse(availability['blocked_date']);
              if (availability['start_time'] == null && availability['end_time'] == null) {
                blockedDates.add(DateTime(blockedDate.year, blockedDate.month, blockedDate.day));
              }
            } catch (e) {
              print('Error parsing blocked date: $e');
            }
          }
        }
      }
    } catch (e) {
      print('Error in getBlockedDatesForNutritionist: $e');
    }

    return blockedDates;
  }

  /// Check if a date is blocked for a professional
  bool isDateBlocked(DateTime date, List<Map<String, dynamic>> availabilities) {
    final selectedDateOnly = DateTime(date.year, date.month, date.day);
    
    for (var availability in availabilities) {
      // Check if this is a blocked date
      if (availability['is_blocked'] == true && availability['blocked_date'] != null) {
        try {
          final blockedDate = DateTime.parse(availability['blocked_date']);
          final blockedDateOnly = DateTime(blockedDate.year, blockedDate.month, blockedDate.day);
          
          if (selectedDateOnly.isAtSameMomentAs(blockedDateOnly)) {
            // Check if it's a full day block
            if (availability['start_time'] == null && availability['end_time'] == null) {
              return true;
            }
          }
        } catch (e) {
          print('Error parsing blocked date: $e');
        }
      }
    }
    
    return false;
  }

  /// Get blocked dates for a professional
  List<DateTime> getBlockedDates(String coachId) {
    final blockedDates = <DateTime>[];
    
    try {
      // Find the coach in our coaches list
      final coach = coaches.firstWhereOrNull((c) => c.id == coachId);
      if (coach != null && coach.availabilities != null) {
        for (var availability in coach.availabilities!) {
          // Check if this is a blocked date
          if (availability['is_blocked'] == true && availability['blocked_date'] != null) {
            try {
              final blockedDate = DateTime.parse(availability['blocked_date']);
              // Check if it's a full day block
              if (availability['start_time'] == null && availability['end_time'] == null) {
                blockedDates.add(DateTime(blockedDate.year, blockedDate.month, blockedDate.day));
              }
            } catch (e) {
              print('Error parsing blocked date: $e');
            }
          }
        }
      }
    } catch (e) {
      print('Error in getBlockedDates: $e');
    }
    
    return blockedDates;
  }

  /// Convert availabilities to time slots for a specific date
  List<TimeSlot> _convertAvailabilitiesToTimeSlots(List<Map<String, dynamic>> availabilities, DateTime date) {
    final timeSlots = <TimeSlot>[];
    
    // Check for blocked dates first
    final blockedDates = <DateTime>[];
    final partialBlocks = <Map<String, dynamic>>[];
    
    for (var availability in availabilities) {
      // Check if this is a blocked date
      if (availability['is_blocked'] == true) {
        if (availability['blocked_date'] != null) {
          try {
            final blockedDate = DateTime.parse(availability['blocked_date']);
            // Check if this is a full day block or partial block
            if (availability['start_time'] == null && availability['end_time'] == null) {
              // Full day block
              blockedDates.add(DateTime(blockedDate.year, blockedDate.month, blockedDate.day));
            } else {
              // Partial block - store for later processing
              partialBlocks.add(availability);
            }
          } catch (e) {
            print('Error parsing blocked date: $e');
          }
        }
      }
    }
    
    // Check if the selected date is fully blocked
    final selectedDateOnly = DateTime(date.year, date.month, date.day);
    if (blockedDates.contains(selectedDateOnly)) {
      // Return empty list as the entire day is blocked
      return timeSlots;
    }
    
    // Process regular availability rules
    for (var availability in availabilities) {
      // Skip blocked entries
      if (availability['is_blocked'] == true) {
        continue;
      }
      
      // Check if this availability is for the selected day of week
      final dayOfWeek = availability['day_of_week'] as String?;
      if (dayOfWeek != null && dayOfWeek == _getDayOfWeek(date)) {
        // Create time slots based on start_time and end_time
        final startTimeStr = availability['start_time'] as String?;
        final endTimeStr = availability['end_time'] as String?;
        
        if (startTimeStr != null && endTimeStr != null) {
          // Parse the time strings and create DateTime objects for the selected date
          final startTime = _combineDateAndTime(date, startTimeStr);
          final endTime = _combineDateAndTime(date, endTimeStr);
          
          // Check if this time slot is partially blocked
          bool isPartiallyBlocked = false;
          DateTime? blockedStartTime;
          DateTime? blockedEndTime;
          
          for (var block in partialBlocks) {
            final blockedDate = DateTime.parse(block['blocked_date']);
            if (blockedDate.year == date.year && 
                blockedDate.month == date.month && 
                blockedDate.day == date.day) {
              // This block is for the same date
              final blockStartTimeStr = block['start_time'] as String?;
              final blockEndTimeStr = block['end_time'] as String?;
              
              if (blockStartTimeStr != null && blockEndTimeStr != null) {
                blockedStartTime = _combineDateAndTime(date, blockStartTimeStr);
                blockedEndTime = _combineDateAndTime(date, blockEndTimeStr);
                
                // Check if there's overlap
                if (!(endTime.isBefore(blockedStartTime) || startTime.isAfter(blockedEndTime))) {
                  isPartiallyBlocked = true;
                  break;
                }
              }
            }
          }
          
          if (!isPartiallyBlocked) {
            // Create a time slot (this is a simplified version - in a real app, you might want to
            // break this down into smaller time slots)
            final timeSlot = TimeSlot(
              id: availability['id'].toString(),
              startTime: startTime,
              endTime: endTime,
              isAvailable: true,
            );
            
            timeSlots.add(timeSlot);
          }
        }
      }
    }
    
    return timeSlots;
  }

  /// Get day of week as string (e.g., 'Monday', 'Tuesday', etc.)
  String _getDayOfWeek(DateTime date) {
    const days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    // DateTime.weekday returns 1 for Monday and 7 for Sunday
    // But our array is 0-indexed with Sunday at index 0
    // So we need to adjust: 1=Monday->1, 2=Tuesday->2, ..., 7=Sunday->0
    final index = date.weekday == 7 ? 0 : date.weekday;
    return days[index];
  }

  /// Combine date and time string into a DateTime object
  DateTime _combineDateAndTime(DateTime date, String timeStr) {
    // Parse time string (format: 'HH:MM:SS')
    final parts = timeStr.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    // final second = int.parse(parts[2]); // We don't need seconds
    
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  /// Select date
  void selectDate(DateTime date) {
    selectedDate.value = date;
    selectedTimeSlot.value = null;
    
    // Reload availability for new date if a professional is selected
    if (selectedCoach.value != null) {
      loadCoachAvailability(selectedCoach.value!.id);
    } else if (selectedNutritionist.value != null) {
      loadNutritionistAvailability(selectedNutritionist.value!.id);
    }
  }

  /// Select time slot
  void selectTimeSlot(TimeSlot timeSlot) {
    selectedTimeSlot.value = timeSlot;
  }

  /// Set appointment notes
  void setNotes(String value) {
    notes.value = value;
  }

  /// Set appointment type
  void setAppointmentType(String type) {
    appointmentType.value = type;
  }

  /// Book appointment
  Future<bool> bookAppointment() async {
    if (selectedCoach.value == null && selectedNutritionist.value == null) {
      Get.snackbar(
        'Error',
        'Please select a professional',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (selectedDate.value == null) {
      Get.snackbar(
        'Error',
        'Please select a date',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (selectedTimeSlot.value == null) {
      Get.snackbar(
        'Error',
        'Please select a time slot',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (isLoading.value) return false;

    try {
      isLoading.value = true;

      // Use the selected time slot's start time
      final DateTime appointmentDateTime = selectedTimeSlot.value!.startTime;

      final appointment = await _appointmentService.bookAppointment(
        coachId: selectedCoach.value?.id,
        nutritionistId: selectedNutritionist.value?.id,
        appointmentType: appointmentType.value,
        scheduledAt: appointmentDateTime,
        durationMinutes: 60,
        notes: notes.value.isNotEmpty ? notes.value : null,
      );

      // Refresh upcoming appointments
      await loadUpcomingAppointments();

      Get.snackbar(
        'Success',
        'Appointment booked successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Reset selection
      selectedCoach.value = null;
      selectedNutritionist.value = null;
      selectedProfessional.value = null;
      selectedTimeSlot.value = null;
      notes.value = '';


      return true;
    } catch (e) {
      String errorMessage = 'Failed to book appointment';
      if (e is ApiException) {
        errorMessage = e.message;
      } else {
        errorMessage = e.toString();
      }
      
      Get.snackbar(
        'Error',
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Load all appointments with pagination
  Future<void> loadAppointments({int page = 1}) async {
    try {
      isLoading.value = true;
      final paginatedAppointments = await _appointmentService.getAppointments(page: page);
      
      if (page == 1) {
        allAppointments.value = paginatedAppointments.data;
      } else {
        allAppointments.addAll(paginatedAppointments.data);
      }
      
      allAppointmentsPagination.value = paginatedAppointments.pagination;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load appointments: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load upcoming appointments with pagination
  Future<void> loadUpcomingAppointments({int page = 1}) async {
    try {
      isLoading.value = true;
      final paginatedAppointments = await _appointmentService.getUpcomingAppointments(page: page);
      
      if (page == 1) {
        upcomingAppointments.value = paginatedAppointments.data;
      } else {
        upcomingAppointments.addAll(paginatedAppointments.data);
      }
      
      upcomingAppointmentsPagination.value = paginatedAppointments.pagination;
    } catch (e) {
      // Handle error silently as this might be called frequently
      print('Error loading upcoming appointments: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Load appointment history with pagination
  Future<void> loadAppointmentHistory({int page = 1}) async {
    try {
      isLoading.value = true;
      final paginatedAppointments = await _appointmentService.getAppointmentHistory(page: page);
      
      if (page == 1) {
        appointmentHistory.value = paginatedAppointments.data;
      } else {
        appointmentHistory.addAll(paginatedAppointments.data);
      }
      
      appointmentHistoryPagination.value = paginatedAppointments.pagination;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load appointment history: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load more appointments for pagination
  Future<void> loadMoreAppointments() async {
    // Prevent multiple simultaneous requests
    if (isLoading.value || 
        allAppointmentsPagination.value == null || 
        !allAppointmentsPagination.value!.hasMorePages) {
      return;
    }
    
    final nextPage = allAppointmentsPagination.value!.currentPage + 1;
    await loadAppointments(page: nextPage);
  }

  /// Load more upcoming appointments for pagination
  Future<void> loadMoreUpcomingAppointments() async {
    // Prevent multiple simultaneous requests
    if (isLoading.value || 
        upcomingAppointmentsPagination.value == null || 
        !upcomingAppointmentsPagination.value!.hasMorePages) {
      return;
    }
    
    final nextPage = upcomingAppointmentsPagination.value!.currentPage + 1;
    await loadUpcomingAppointments(page: nextPage);
  }

  /// Load more appointment history for pagination
  Future<void> loadMoreAppointmentHistory() async {
    // Prevent multiple simultaneous requests
    if (isLoading.value || 
        appointmentHistoryPagination.value == null || 
        !appointmentHistoryPagination.value!.hasMorePages) {
      return;
    }
    
    final nextPage = appointmentHistoryPagination.value!.currentPage + 1;
    await loadAppointmentHistory(page: nextPage);
  }

  /// Cancel appointment
  Future<void> cancelAppointment(String appointmentId) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      await _appointmentService.cancelAppointment(appointmentId);
      await loadAppointments();
      await loadUpcomingAppointments();
      await loadAppointmentHistory();

      Get.snackbar(
        'Success',
        'Appointment canceled successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to cancel appointment: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Update appointment
  Future<bool> updateAppointment({
    required String appointmentId,
    DateTime? newDateTime,
    String? newNotes,
  }) async {
    if (isLoading.value) return false;

    try {
      isLoading.value = true;
      final appointment = await _appointmentService.updateAppointment(
        appointmentId: appointmentId,
        scheduledAt: newDateTime,
        notes: newNotes,
      );
      
      // Update the appointment in the lists
      final upcomingIndex = upcomingAppointments.indexWhere((a) => a.id == appointmentId);
      if (upcomingIndex != -1) {
        upcomingAppointments[upcomingIndex] = appointment;
      }

      final allIndex = allAppointments.indexWhere((a) => a.id == appointmentId);
      if (allIndex != -1) {
        allAppointments[allIndex] = appointment;
      }

      Get.snackbar(
        'Success',
        'Appointment updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update appointment: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
