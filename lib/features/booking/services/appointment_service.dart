import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/services/api_service.dart';
import 'package:fitwnata_app/core/models/api_response.dart';
import 'package:fitwnata_app/features/booking/models/appointment_models.dart';

class AppointmentService {
  final ApiService _apiService = ApiService.instance;

  /// Get available coaches
  Future<List<Coach>> getCoaches() async {
    try {
      final response = await _apiService.get<List<Coach>>(
        ApiConstants.appointmentsCoaches,
        fromJson: (json) {
          print('Raw Coach API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Coach Data: $data'); // Debug log
                if (data is List) {
                  print('Number of coaches: ${data.length}'); // Debug log
                  final coaches = data.map<Coach>((coach) => Coach.fromJson(coach as Map<String, dynamic>)).toList();
                  print('Parsed coaches: $coaches'); // Debug log
                  return coaches;
                }
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data array
              final data = json['data'];
              print('Direct Coach Data: $data'); // Debug log
              if (data is List) {
                print('Number of coaches: ${data.length}'); // Debug log
                final coaches = data.map<Coach>((coach) => Coach.fromJson(coach as Map<String, dynamic>)).toList();
                print('Parsed coaches: $coaches'); // Debug log
                return coaches;
              }
            }
          } else if (json is List) {
            // Handle case where response is directly a list
            print('Direct List Response: $json'); // Debug log
            print('Number of coaches: ${json.length}'); // Debug log
            final coaches = json.map<Coach>((coach) => Coach.fromJson(coach as Map<String, dynamic>)).toList();
            print('Parsed coaches: $coaches'); // Debug log
            return coaches;
          }
          throw Exception('Unexpected response format for coaches: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.length} coaches'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading coaches: $e'); // Debug log
      rethrow;
    }
  }

  /// Get available nutritionists
  Future<List<Coach>> getNutritionists() async {
    try {
      final response = await _apiService.get<List<Coach>>(
        '${ApiConstants.appointments}/nutritionists',
        fromJson: (json) {
          print('Raw Nutritionist API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Nutritionist Data: $data'); // Debug log
                if (data is List) {
                  print('Number of nutritionists: ${data.length}'); // Debug log
                  final nutritionists = data.map<Coach>((nutritionist) => Coach.fromJson(nutritionist as Map<String, dynamic>)).toList();
                  print('Parsed nutritionists: $nutritionists'); // Debug log
                  return nutritionists;
                }
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data array
              final data = json['data'];
              print('Direct Nutritionist Data: $data'); // Debug log
              if (data is List) {
                print('Number of nutritionists: ${data.length}'); // Debug log
                final nutritionists = data.map<Coach>((nutritionist) => Coach.fromJson(nutritionist as Map<String, dynamic>)).toList();
                print('Parsed nutritionists: $nutritionists'); // Debug log
                return nutritionists;
              }
            }
          } else if (json is List) {
            // Handle case where response is directly a list
            print('Direct List Response: $json'); // Debug log
            print('Number of nutritionists: ${json.length}'); // Debug log
            final nutritionists = json.map<Coach>((nutritionist) => Coach.fromJson(nutritionist as Map<String, dynamic>)).toList();
            print('Parsed nutritionists: $nutritionists'); // Debug log
            return nutritionists;
          }
          throw Exception('Unexpected response format for nutritionists: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.length} nutritionists'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading nutritionists: $e'); // Debug log
      rethrow;
    }
  }

  /// Get all available professionals
  Future<List<ProfessionalAvailability>> getProfessionals() async {
    try {
      final response = await _apiService.get<List<ProfessionalAvailability>>(
        '${ApiConstants.appointments}/professionals',
        fromJson: (json) {
          print('Raw Professionals API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Professional Data: $data'); // Debug log
                if (data is List) {
                  print('Number of professionals: ${data.length}'); // Debug log
                  final professionals = data.map<ProfessionalAvailability>((professional) => ProfessionalAvailability.fromJson(professional as Map<String, dynamic>)).toList();
                  print('Parsed professionals: $professionals'); // Debug log
                  return professionals;
                }
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data array
              final data = json['data'];
              print('Direct Professional Data: $data'); // Debug log
              if (data is List) {
                print('Number of professionals: ${data.length}'); // Debug log
                final professionals = data.map<ProfessionalAvailability>((professional) => ProfessionalAvailability.fromJson(professional as Map<String, dynamic>)).toList();
                print('Parsed professionals: $professionals'); // Debug log
                return professionals;
              }
            }
          } else if (json is List) {
            // Handle case where response is directly a list
            print('Direct List Response: $json'); // Debug log
            print('Number of professionals: ${json.length}'); // Debug log
            final professionals = json.map<ProfessionalAvailability>((professional) => ProfessionalAvailability.fromJson(professional as Map<String, dynamic>)).toList();
            print('Parsed professionals: $professionals'); // Debug log
            return professionals;
          }
          throw Exception('Unexpected response format for professionals: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.length} professionals'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading professionals: $e'); // Debug log
      rethrow;
    }
  }

  /// Get coach availability
  Future<List<Map<String, dynamic>>> getCoachAvailability(String coachId) async {
    try {
      final response = await _apiService.get<List<Map<String, dynamic>>>(
        ApiConstants.appointmentsCoachAvailability.replaceFirst('{coach}', coachId),
        fromJson: (json) {
          print('Raw Coach Availability API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Availability Data: $data'); // Debug log
                // Handle case where response is a list of professionals with embedded availabilities
                if (data is List) {
                  print('Number of professionals: ${data.length}'); // Debug log
                  // Find the specific coach in the list
                  for (var professional in data) {
                    if (professional is Map<String, dynamic> && 
                        professional.containsKey('id') && 
                        professional['id'].toString() == coachId &&
                        professional.containsKey('availabilities')) {
                      final availabilities = professional['availabilities'] as List;
                      print('Number of availabilities for coach $coachId: ${availabilities.length}'); // Debug log
                      // Return the availabilities as List<Map<String, dynamic>>
                      return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
                    }
                  }
                  // If we didn't find the coach or it has no availabilities
                  return <Map<String, dynamic>>[];
                }
                // Handle case where response is a single coach object with embedded availabilities
                else if (data is Map<String, dynamic> && data.containsKey('availabilities')) {
                  final availabilities = data['availabilities'] as List;
                  print('Number of availabilities: ${availabilities.length}'); // Debug log
                  // Return the availabilities as List<Map<String, dynamic>>
                  return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
                }
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data array
              final data = json['data'];
              print('Direct Availability Data: $data'); // Debug log
              // Handle case where response is a list of professionals with embedded availabilities
              if (data is List) {
                print('Number of professionals: ${data.length}'); // Debug log
                // Find the specific coach in the list
                for (var professional in data) {
                  if (professional is Map<String, dynamic> && 
                      professional.containsKey('id') && 
                      professional['id'].toString() == coachId &&
                      professional.containsKey('availabilities')) {
                    final availabilities = professional['availabilities'] as List;
                    print('Number of availabilities for coach $coachId: ${availabilities.length}'); // Debug log
                    // Return the availabilities as List<Map<String, dynamic>>
                    return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
                  }
                }
                // If we didn't find the coach or it has no availabilities
                return <Map<String, dynamic>>[];
              }
              // Handle case where response is a single coach object with embedded availabilities
              else if (data is Map<String, dynamic> && data.containsKey('availabilities')) {
                final availabilities = data['availabilities'] as List;
                print('Number of availabilities: ${availabilities.length}'); // Debug log
                // Return the availabilities as List<Map<String, dynamic>>
                return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
              }
            }
          } else if (json is List) {
            // Handle case where response is directly a list of professionals
            print('Direct List Response: $json'); // Debug log
            print('Number of professionals: ${json.length}'); // Debug log
            // Find the specific coach in the list
            for (var professional in json) {
              if (professional is Map<String, dynamic> && 
                  professional.containsKey('id') && 
                  professional['id'].toString() == coachId &&
                  professional.containsKey('availabilities')) {
                final availabilities = professional['availabilities'] as List;
                print('Number of availabilities for coach $coachId: ${availabilities.length}'); // Debug log
                // Return the availabilities as List<Map<String, dynamic>>
                return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
              }
            }
            // If we didn't find the coach or it has no availabilities
            return <Map<String, dynamic>>[];
          } else if (json is Map<String, dynamic> && json.containsKey('availabilities')) {
            // Handle case where response is directly a coach object with embedded availabilities
            final availabilities = json['availabilities'] as List;
            print('Number of availabilities: ${availabilities.length}'); // Debug log
            // Return the availabilities as List<Map<String, dynamic>>
            return availabilities.map((slot) => slot as Map<String, dynamic>).toList();
          }
          throw Exception('Unexpected response format for coach availability: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.length} availabilities'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading coach availability: $e'); // Debug log
      rethrow;
    }
  }

  /// Book an appointment
  Future<Appointment> bookAppointment({
    String? coachId,
    String? nutritionistId,
    required String appointmentType,
    required DateTime scheduledAt,
    int durationMinutes = 60,
    String? notes,
  }) async {
    try {
      final requestData = {
        'appointment_type': appointmentType,
        'scheduled_at': scheduledAt.toIso8601String(),
        'duration_minutes': durationMinutes,
      };

      if (coachId != null) {
        requestData['coach_id'] = coachId;
      }

      if (nutritionistId != null) {
        requestData['nutritionist_id'] = nutritionistId;
      }

      if (notes != null && notes.isNotEmpty) {
        requestData['notes'] = notes;
      }

      final response = await _apiService.post<Appointment>(
        ApiConstants.appointments,
        data: requestData,
        fromJson: (json) {
          print('Raw Book Appointment API Response: $json'); // Debug log
          // The API returns the appointment data directly on success
          if (json is Map<String, dynamic>) {
            // Check if this is an error response (has success field with false value)
            if (json.containsKey('success') && json['success'] == false) {
              // Handle error responses
              final message = json['message'] ?? 'Failed to book appointment';
              throw message;
            } else {
              // This is a successful response with appointment data directly
              // Or it might be in the standard format with a data field
              if (json.containsKey('data') && json['data'] is Map<String, dynamic>) {
                return Appointment.fromJson(json['data'] as Map<String, dynamic>);
              } else {
                // Direct appointment data
                return Appointment.fromJson(json);
              }
            }
          }
          throw Exception('Unexpected response format for booking appointment: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      // Since the API might return data directly without the success/data wrapper,
      // response.success might be false even though the request succeeded
      // We need to check if we have valid data
      if (response.data != null) {
        print('Successfully booked appointment: ${response.data!.id}'); // Debug log
        return response.data!;
      } else {
        // If we don't have data and success is false, check if this is actually a success
        // by checking if the response has appointment-like fields
        if (!response.success && response.message.isEmpty) {
          // This might be a case where the API returned data directly but ApiResponse
          // set success to false because there was no 'success' field
          throw response.message;
        } else {
          // This is a real error
          throw response;
        }
      }
    } on ApiException {
      // Re-throw ApiException as is
      rethrow;
    } catch (e) {
      print('Error booking appointment: $e'); // Debug log
      // Wrap any other exception in an ApiException
      throw ApiException(message: 'Failed to book appointment: ${e.toString()}');
    }
  }

  /// Get user's appointments with pagination
  Future<PaginatedAppointments> getAppointments({int page = 1}) async {
    try {
      final response = await _apiService.get<PaginatedAppointments>(
        '${ApiConstants.appointments}?page=$page',
        fromJson: (json) {
          print('Raw Appointments API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                print('Appointments Data: $json'); // Debug log
                return PaginatedAppointments.fromJson(json);
              }
            } else if (json.containsKey('data')) {
              // Handle case where response has data field but no success field
              print('Direct Appointments Data: $json'); // Debug log
              return PaginatedAppointments.fromJson(json);
            }
          } else if (json is List) {
            // Handle case where response is directly a list of appointments
            print('Direct List Response: $json'); // Debug log
            print('Number of appointments: ${json.length}'); // Debug log
            final appointments = json.map<Appointment>((appointment) => Appointment.fromJson(appointment as Map<String, dynamic>)).toList();
            print('Parsed appointments: $appointments'); // Debug log
            
            // Create a default pagination object since we don't have pagination info
            final pagination = AppointmentPagination(
              currentPage: 1,
              lastPage: 1,
              perPage: appointments.length,
              total: appointments.length,
              from: 1,
              to: appointments.length,
              hasMorePages: false,
            );
            
            return PaginatedAppointments(
              data: appointments,
              pagination: pagination,
            );
          }
          throw Exception('Unexpected response format for appointments: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.data.length} appointments'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading appointments: $e'); // Debug log
      rethrow;
    }
  }

  /// Get user's upcoming appointments with pagination
  Future<PaginatedAppointments> getUpcomingAppointments({int page = 1}) async {
    try {
      final response = await _apiService.get<PaginatedAppointments>(
        '${ApiConstants.appointmentsUpcoming}?page=$page',
        fromJson: (json) {
          print('Raw Upcoming Appointments API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                print('Upcoming Appointments Data: $json'); // Debug log
                return PaginatedAppointments.fromJson(json);
              }
            } else if (json.containsKey('data')) {
              // Handle case where response has data field but no success field
              print('Direct Upcoming Appointments Data: $json'); // Debug log
              return PaginatedAppointments.fromJson(json);
            }
          } else if (json is List) {
            // Handle case where response is directly a list of appointments
            print('Direct List Response: $json'); // Debug log
            print('Number of appointments: ${json.length}'); // Debug log
            final appointments = json.map<Appointment>((appointment) => Appointment.fromJson(appointment as Map<String, dynamic>)).toList();
            print('Parsed appointments: $appointments'); // Debug log
            
            // Create a default pagination object since we don't have pagination info
            final pagination = AppointmentPagination(
              currentPage: 1,
              lastPage: 1,
              perPage: appointments.length,
              total: appointments.length,
              from: 1,
              to: appointments.length,
              hasMorePages: false,
            );
            
            return PaginatedAppointments(
              data: appointments,
              pagination: pagination,
            );
          }
          throw Exception('Unexpected response format for upcoming appointments: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.data.length} upcoming appointments'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading upcoming appointments: $e'); // Debug log
      rethrow;
    }
  }

  /// Get user's appointment history with pagination
  Future<PaginatedAppointments> getAppointmentHistory({int page = 1}) async {
    try {
      final response = await _apiService.get<PaginatedAppointments>(
        '${ApiConstants.appointmentsHistory}?page=$page',
        fromJson: (json) {
          print('Raw Appointment History API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                print('Appointment History Data: $json'); // Debug log
                return PaginatedAppointments.fromJson(json);
              }
            } else if (json.containsKey('data')) {
              // Handle case where response has data field but no success field
              print('Direct Appointment History Data: $json'); // Debug log
              return PaginatedAppointments.fromJson(json);
            }
          } else if (json is List) {
            // Handle case where response is directly a list of appointments
            print('Direct List Response: $json'); // Debug log
            print('Number of appointments: ${json.length}'); // Debug log
            final appointments = json.map<Appointment>((appointment) => Appointment.fromJson(appointment as Map<String, dynamic>)).toList();
            print('Parsed appointments: $appointments'); // Debug log
            
            // Create a default pagination object since we don't have pagination info
            final pagination = AppointmentPagination(
              currentPage: 1,
              lastPage: 1,
              perPage: appointments.length,
              total: appointments.length,
              from: 1,
              to: appointments.length,
              hasMorePages: false,
            );
            
            return PaginatedAppointments(
              data: appointments,
              pagination: pagination,
            );
          }
          throw Exception('Unexpected response format for appointment history: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.data.length} appointment history items'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading appointment history: $e'); // Debug log
      rethrow;
    }
  }

  /// Get appointment details
  Future<Appointment> getAppointmentDetails(String appointmentId) async {
    try {
      final response = await _apiService.get<Appointment>(
        '${ApiConstants.appointments}/$appointmentId',
        fromJson: (json) {
          print('Raw Appointment Details API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Appointment Details Data: $data'); // Debug log
                return Appointment.fromJson(data as Map<String, dynamic>);
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data object
              final data = json['data'];
              print('Direct Appointment Details Data: $data'); // Debug log
              return Appointment.fromJson(data as Map<String, dynamic>);
            }
          }
          throw Exception('Unexpected response format for appointment details: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully loaded appointment details: ${response.data!.id}'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error loading appointment details: $e'); // Debug log
      rethrow;
    }
  }

  /// Update an appointment
  Future<Appointment> updateAppointment({
    required String appointmentId,
    DateTime? scheduledAt,
    String? notes,
  }) async {
    try {
      final requestData = <String, dynamic>{};
      
      if (scheduledAt != null) {
        requestData['scheduled_at'] = scheduledAt.toIso8601String();
      }
      
      if (notes != null) {
        requestData['notes'] = notes;
      }

      final response = await _apiService.put<Appointment>(
        '${ApiConstants.appointments}/$appointmentId',
        data: requestData,
        fromJson: (json) {
          print('Raw Update Appointment API Response: $json'); // Debug log
          if (json is Map<String, dynamic>) {
            // Check if we have a success field and it's true
            if (json.containsKey('success') && json['success'] == true) {
              if (json.containsKey('data')) {
                final data = json['data'];
                print('Updated Appointment Data: $data'); // Debug log
                return Appointment.fromJson(data as Map<String, dynamic>);
              }
            } else if (json.containsKey('data')) {
              // Handle case where response is directly the data object
              final data = json['data'];
              print('Direct Updated Appointment Data: $data'); // Debug log
              return Appointment.fromJson(data as Map<String, dynamic>);
            }
          }
          throw Exception('Unexpected response format for updating appointment: $json');
        },
      );

      print('API Response: ${response.success}, Data: ${response.data}'); // Debug log
      if (response.success && response.data != null) {
        print('Successfully updated appointment: ${response.data!.id}'); // Debug log
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('Error updating appointment: $e'); // Debug log
      rethrow;
    }
  }

  /// Cancel an appointment
  Future<void> cancelAppointment(String appointmentId) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.appointments}/$appointmentId',
        fromJson: (json) {
          print('Raw Cancel Appointment API Response: $json'); // Debug log
          // DELETE requests might not return data, but we still want to check success
          return null;
        },
      );

      print('API Response: ${response.success}, Message: ${response.message}'); // Debug log
      if (!response.success) {
        throw response.message;
      }
    } catch (e) {
      print('Error canceling appointment: $e'); // Debug log
      rethrow;
    }
  }
}