/// Coach model (also used for nutritionists)
class Coach {
  final String id;
  final String name;
  final String email;
  final String? lastName;
  final String? displayName;
  final String? profilePhotoUrl;
  final String? phone;
  final String? bio;
  final String? whatsapp;
  final String? socialId;
  final String? socialProvider;
  final bool? isActive;
  final List<Map<String, dynamic>>? availabilities;
  final String? emailVerifiedAt;
  final String? createdAt;
  final String? updatedAt;

  Coach({
    required this.id,
    required this.name,
    required this.email,
    this.lastName,
    this.displayName,
    this.profilePhotoUrl,
    this.phone,
    this.bio,
    this.whatsapp,
    this.socialId,
    this.socialProvider,
    this.isActive,
    this.availabilities,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Coach.fromJson(Map<String, dynamic> json) {
    print('Parsing Coach from JSON: $json'); // Debug log
    
    // Handle availabilities safely
    List<Map<String, dynamic>>? availabilitiesList;
    if (json['availabilities'] != null) {
      try {
        if (json['availabilities'] is List) {
          availabilitiesList = (json['availabilities'] as List)
              .map((item) => item as Map<String, dynamic>)
              .toList();
        }
      } catch (e) {
        print('Error parsing availabilities: $e');
        availabilitiesList = null;
      }
    }
    
    return Coach(
      id: json['id'].toString(), // Ensure id is always a string
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      lastName: json['last_name'],
      displayName: json['display_name'],
      profilePhotoUrl: json['profile_photo_url'],
      phone: json['phone'],
      bio: json['bio'],
      whatsapp: json['whatsapp'],
      socialId: json['social_id'],
      socialProvider: json['social_provider'],
      isActive: json['is_active'] == '1' || json['is_active'] == 1 || json['is_active'] == true,
      availabilities: availabilitiesList,
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
  
  // Getter for full name
  String get fullName => lastName != null && lastName!.isNotEmpty ? '$name $lastName' : name;
  
  // Getter for display name
  String get displayTitle => displayName ?? 'Fitness Coach';
}

/// Appointment model
class Appointment {
  final String id;
  final String userId;
  final String? coachId;
  final String? nutritionistId;
  final Coach? coach;
  final Coach? nutritionist; // Add this field
  final String appointmentType;
  final DateTime scheduledAt;
  final int durationMinutes;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Appointment({
    required this.id,
    required this.userId,
    this.coachId,
    this.nutritionistId,
    this.coach,
    this.nutritionist, // Add this field
    required this.appointmentType,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      coachId: json['coach_id']?.toString(),
      nutritionistId: json['nutritionist_id']?.toString(),
      coach: json['coach'] != null ? Coach.fromJson(json['coach'] as Map<String, dynamic>) : null,
      nutritionist: json['nutritionist'] != null ? Coach.fromJson(json['nutritionist'] as Map<String, dynamic>) : null, // Add this line
      appointmentType: json['appointment_type'] ?? '',
      scheduledAt: json['scheduled_at'] != null ? DateTime.parse(json['scheduled_at']) : DateTime.now(),
      durationMinutes: json['duration_minutes'] is String ? int.parse(json['duration_minutes']) : json['duration_minutes'] ?? 60,
      status: json['status'] ?? 'pending',
      notes: json['notes'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : DateTime.now(),
    );
  }

  bool get isScheduled => status == 'confirmed' || status == 'pending';
  bool get isCompleted => status == 'completed';
  bool get isCanceled => status == 'cancelled';
  
  // Getter for the professional (coach or nutritionist)
  Coach? get professional => coach ?? nutritionist;
  
  // Getter for professional type
  String get professionalType => nutritionist != null ? 'Nutritionist' : 'Coach';
}

/// Time slot model
class TimeSlot {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final bool isAvailable;

  TimeSlot({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    // Handle both direct time slot format and availability rule format
    if (json.containsKey('start_time') && json['start_time'] != null) {
      // Direct time slot format
      return TimeSlot(
        id: json['id'].toString(),
        startTime: DateTime.parse(json['start_time']),
        endTime: DateTime.parse(json['end_time']),
        isAvailable: json['is_available'] ?? true,
      );
    } else if (json.containsKey('start_time') || json.containsKey('end_time')) {
      // Availability rule format with time strings
      // We'll need to combine with a date to create actual DateTime objects
      // For now, we'll create placeholder dates
      final now = DateTime.now();
      return TimeSlot(
        id: json['id'].toString(),
        startTime: now,
        endTime: now.add(const Duration(hours: 1)),
        isAvailable: !(json['is_blocked'] ?? false),
      );
    } else {
      // Fallback for any other format
      final now = DateTime.now();
      return TimeSlot(
        id: json['id'].toString(),
        startTime: now,
        endTime: now.add(const Duration(hours: 1)),
        isAvailable: true,
      );
    }
  }
}

/// Availability model
class ProfessionalAvailability {
  final String id;
  final String name;
  final String email;
  final String type;
  final List<TimeSlot> availabilities;

  ProfessionalAvailability({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    required this.availabilities,
  });

  factory ProfessionalAvailability.fromJson(Map<String, dynamic> json) {
    // Handle the case where availabilities might be null
    List<TimeSlot> availabilityList = [];
    if (json['availabilities'] != null) {
      try {
        if (json['availabilities'] is List) {
          availabilityList = (json['availabilities'] as List)
              .map((slot) => TimeSlot.fromJson(slot as Map<String, dynamic>))
              .toList();
        }
      } catch (e) {
        print('Error parsing professional availabilities: $e');
        availabilityList = [];
      }
    }
    
    return ProfessionalAvailability(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      type: json['type'] ?? 'coach',
      availabilities: availabilityList,
    );
  }
}

/// Pagination model for appointments
class AppointmentPagination {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;
  final int from;
  final int to;
  final bool hasMorePages;

  AppointmentPagination({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
    required this.from,
    required this.to,
    required this.hasMorePages,
  });

  factory AppointmentPagination.fromJson(Map<String, dynamic> json) {
    return AppointmentPagination(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      perPage: json['per_page'] as int? ?? 10,
      total: json['total'] as int? ?? 0,
      from: json['from'] as int? ?? 0,
      to: json['to'] as int? ?? 0,
      hasMorePages: json['has_more_pages'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'last_page': lastPage,
      'per_page': perPage,
      'total': total,
      'from': from,
      'to': to,
      'has_more_pages': hasMorePages,
    };
  }
}

/// Paginated appointments response
class PaginatedAppointments {
  final List<Appointment> data;
  final AppointmentPagination pagination;

  PaginatedAppointments({
    required this.data,
    required this.pagination,
  });

  factory PaginatedAppointments.fromJson(Map<String, dynamic> json) {
    List<Appointment> appointments = [];
    AppointmentPagination pagination = AppointmentPagination(
      currentPage: 1,
      lastPage: 1,
      perPage: 10,
      total: 0,
      from: 0,
      to: 0,
      hasMorePages: false,
    );

    if (json.containsKey('data') && json['data'] is List) {
      appointments = (json['data'] as List)
          .map((item) => Appointment.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    if (json.containsKey('pagination') && json['pagination'] is Map<String, dynamic>) {
      pagination = AppointmentPagination.fromJson(json['pagination'] as Map<String, dynamic>);
    }

    return PaginatedAppointments(
      data: appointments,
      pagination: pagination,
    );
  }
}
