import 'dart:convert';
/// status : true
/// message : "Coach/Nutritionist Dashboard Data"
/// stats : {"total_clients":4,"active_clients":4,"new_this_month":4,"appointments":4}
/// active_clients : [{"id":10,"name":"Carol","email":"carol@example.com","email_verified_at":"2025-09-07T16:00:39.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-07T15:49:13.000000Z","updated_at":"2025-09-07T16:00:42.000000Z","last_name":"Johnson","display_name":"Carol Johnson","whatsapp":null,"phone":"+1234567898","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending","profile":null},{"id":11,"name":"Daniel","email":"daniel@example.com","email_verified_at":"2025-09-07T16:00:39.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-07T15:49:13.000000Z","updated_at":"2025-09-07T16:00:42.000000Z","last_name":"Lee","display_name":"Daniel Lee","whatsapp":null,"phone":"+1234567899","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending","profile":null},{"id":15,"name":"Henry","email":"henry@example.com","email_verified_at":"2025-09-07T16:00:41.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-07T15:49:13.000000Z","updated_at":"2025-09-07T16:00:42.000000Z","last_name":"Taylor","display_name":"Henry Taylor","whatsapp":null,"phone":"+1234567803","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending","profile":null},{"id":24,"name":"Ahmad","email":"Ahmad2@gmail.com","email_verified_at":"2025-09-20T18:09:40.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-20T18:09:40.000000Z","updated_at":"2025-09-20T18:09:40.000000Z","last_name":null,"display_name":null,"whatsapp":null,"phone":null,"bio":null,"profile_photo_url":"http://127.0.0.1:8000/assets/images/default.png","status":"pending","profile":null}]
/// today_schedule : [{"id":8,"user_id":15,"coach_id":5,"nutritionist_id":null,"appointment_type":"fitness_consultation","scheduled_at":"2025-10-16T15:00:00.000000Z","duration_minutes":60,"status":"completed","notes":"Athletic performance assessment completed successfully","created_at":"2025-09-07T15:49:14.000000Z","updated_at":"2025-09-07T15:49:14.000000Z","user":{"id":15,"name":"Henry","email":"henry@example.com","email_verified_at":"2025-09-07T16:00:41.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-07T15:49:13.000000Z","updated_at":"2025-09-07T16:00:42.000000Z","last_name":"Taylor","display_name":"Henry Taylor","whatsapp":null,"phone":"+1234567803","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending","profile":null}}]

TrainerDashboardModel trainerDashboardModelFromJson(String str) => TrainerDashboardModel.fromJson(json.decode(str));
String trainerDashboardModelToJson(TrainerDashboardModel data) => json.encode(data.toJson());
class TrainerDashboardModel {
  TrainerDashboardModel({
      this.status, 
      this.message, 
      this.stats, 
      this.activeClients, 
      this.todaySchedule,});

  TrainerDashboardModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    stats = json['stats'] != null ? Stats.fromJson(json['stats']) : null;
    if (json['active_clients'] != null) {
      activeClients = [];
      json['active_clients'].forEach((v) {
        activeClients?.add(ActiveClients.fromJson(v));
      });
    }
    if (json['today_schedule'] != null) {
      todaySchedule = [];
      json['today_schedule'].forEach((v) {
        todaySchedule?.add(TodaySchedule.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  Stats? stats;
  List<ActiveClients>? activeClients;
  List<TodaySchedule>? todaySchedule;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (stats != null) {
      map['stats'] = stats?.toJson();
    }
    if (activeClients != null) {
      map['active_clients'] = activeClients?.map((v) => v.toJson()).toList();
    }
    if (todaySchedule != null) {
      map['today_schedule'] = todaySchedule?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 8
/// user_id : 15
/// coach_id : 5
/// nutritionist_id : null
/// appointment_type : "fitness_consultation"
/// scheduled_at : "2025-10-16T15:00:00.000000Z"
/// duration_minutes : 60
/// status : "completed"
/// notes : "Athletic performance assessment completed successfully"
/// created_at : "2025-09-07T15:49:14.000000Z"
/// updated_at : "2025-09-07T15:49:14.000000Z"
/// user : {"id":15,"name":"Henry","email":"henry@example.com","email_verified_at":"2025-09-07T16:00:41.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":1,"created_at":"2025-09-07T15:49:13.000000Z","updated_at":"2025-09-07T16:00:42.000000Z","last_name":"Taylor","display_name":"Henry Taylor","whatsapp":null,"phone":"+1234567803","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending","profile":null}

TodaySchedule todayScheduleFromJson(String str) => TodaySchedule.fromJson(json.decode(str));
String todayScheduleToJson(TodaySchedule data) => json.encode(data.toJson());
class TodaySchedule {
  TodaySchedule({
      this.id, 
      this.userId, 
      this.coachId, 
      this.nutritionistId, 
      this.appointmentType, 
      this.scheduledAt, 
      this.durationMinutes, 
      this.status, 
      this.notes, 
      this.createdAt, 
      this.updatedAt, 
      this.user,});

  TodaySchedule.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    coachId = json['coach_id'];
    nutritionistId = json['nutritionist_id'];
    appointmentType = json['appointment_type'];
    scheduledAt = json['scheduled_at'];
    durationMinutes = json['duration_minutes'];
    status = json['status'];
    notes = json['notes'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
  dynamic id;
  dynamic userId;
  dynamic coachId;
  dynamic nutritionistId;
  String? appointmentType;
  String? scheduledAt;
  dynamic durationMinutes;
  String? status;
  String? notes;
  String? createdAt;
  String? updatedAt;
  User? user;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['coach_id'] = coachId;
    map['nutritionist_id'] = nutritionistId;
    map['appointment_type'] = appointmentType;
    map['scheduled_at'] = scheduledAt;
    map['duration_minutes'] = durationMinutes;
    map['status'] = status;
    map['notes'] = notes;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (user != null) {
      map['user'] = user?.toJson();
    }
    return map;
  }

}

/// id : 15
/// name : "Henry"
/// email : "henry@example.com"
/// email_verified_at : "2025-09-07T16:00:41.000000Z"
/// social_id : null
/// social_provider : null
/// stripe_customer_id : null
/// is_active : 1
/// created_at : "2025-09-07T15:49:13.000000Z"
/// updated_at : "2025-09-07T16:00:42.000000Z"
/// last_name : "Taylor"
/// display_name : "Henry Taylor"
/// whatsapp : null
/// phone : "+1234567803"
/// bio : null
/// profile_photo_url : "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80"
/// status : "pending"
/// profile : null

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());
class User {
  User({
      this.id, 
      this.name, 
      this.email, 
      this.emailVerifiedAt, 
      this.socialId, 
      this.socialProvider, 
      this.stripeCustomerId, 
      this.isActive, 
      this.createdAt, 
      this.updatedAt, 
      this.lastName, 
      this.displayName, 
      this.whatsapp, 
      this.phone, 
      this.bio, 
      this.profilePhotoUrl, 
      this.status, 
      this.profile,});

  User.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    socialId = json['social_id'];
    socialProvider = json['social_provider'];
    stripeCustomerId = json['stripe_customer_id'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    lastName = json['last_name'];
    displayName = json['display_name'];
    whatsapp = json['whatsapp'];
    phone = json['phone'];
    bio = json['bio'];
    profilePhotoUrl = json['profile_photo_url'];
    status = json['status'];
    profile = json['profile'];
  }
  dynamic id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  dynamic socialId;
  dynamic socialProvider;
  dynamic stripeCustomerId;
  dynamic isActive;
  String? createdAt;
  String? updatedAt;
  String? lastName;
  String? displayName;
  dynamic whatsapp;
  String? phone;
  dynamic bio;
  String? profilePhotoUrl;
  String? status;
  dynamic profile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['social_id'] = socialId;
    map['social_provider'] = socialProvider;
    map['stripe_customer_id'] = stripeCustomerId;
    map['is_active'] = isActive;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['last_name'] = lastName;
    map['display_name'] = displayName;
    map['whatsapp'] = whatsapp;
    map['phone'] = phone;
    map['bio'] = bio;
    map['profile_photo_url'] = profilePhotoUrl;
    map['status'] = status;
    map['profile'] = profile;
    return map;
  }

}

/// id : 10
/// name : "Carol"
/// email : "carol@example.com"
/// email_verified_at : "2025-09-07T16:00:39.000000Z"
/// social_id : null
/// social_provider : null
/// stripe_customer_id : null
/// is_active : 1
/// created_at : "2025-09-07T15:49:13.000000Z"
/// updated_at : "2025-09-07T16:00:42.000000Z"
/// last_name : "Johnson"
/// display_name : "Carol Johnson"
/// whatsapp : null
/// phone : "+1234567898"
/// bio : null
/// profile_photo_url : "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80"
/// status : "pending"
/// profile : null

ActiveClients activeClientsFromJson(String str) => ActiveClients.fromJson(json.decode(str));
String activeClientsToJson(ActiveClients data) => json.encode(data.toJson());
class ActiveClients {
  ActiveClients({
      this.id, 
      this.name, 
      this.email, 
      this.emailVerifiedAt, 
      this.socialId, 
      this.socialProvider, 
      this.stripeCustomerId, 
      this.isActive, 
      this.createdAt, 
      this.updatedAt, 
      this.lastName, 
      this.displayName, 
      this.whatsapp, 
      this.phone, 
      this.bio, 
      this.profilePhotoUrl, 
      this.status, 
      this.profile,});

  ActiveClients.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    socialId = json['social_id'];
    socialProvider = json['social_provider'];
    stripeCustomerId = json['stripe_customer_id'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    lastName = json['last_name'];
    displayName = json['display_name'];
    whatsapp = json['whatsapp'];
    phone = json['phone'];
    bio = json['bio'];
    profilePhotoUrl = json['profile_photo_url'];
    status = json['status'];
    profile = json['profile'];
  }
  dynamic id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  dynamic socialId;
  dynamic socialProvider;
  dynamic stripeCustomerId;
  dynamic isActive;
  String? createdAt;
  String? updatedAt;
  String? lastName;
  String? displayName;
  dynamic whatsapp;
  String? phone;
  dynamic bio;
  String? profilePhotoUrl;
  String? status;
  dynamic profile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['social_id'] = socialId;
    map['social_provider'] = socialProvider;
    map['stripe_customer_id'] = stripeCustomerId;
    map['is_active'] = isActive;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['last_name'] = lastName;
    map['display_name'] = displayName;
    map['whatsapp'] = whatsapp;
    map['phone'] = phone;
    map['bio'] = bio;
    map['profile_photo_url'] = profilePhotoUrl;
    map['status'] = status;
    map['profile'] = profile;
    return map;
  }

}

/// total_clients : 4
/// active_clients : 4
/// new_this_month : 4
/// appointments : 4

Stats statsFromJson(String str) => Stats.fromJson(json.decode(str));
String statsToJson(Stats data) => json.encode(data.toJson());
class Stats {
  Stats({
      this.totalClients, 
      this.activeClients, 
      this.newThisMonth, 
      this.appointments,});

  Stats.fromJson(dynamic json) {
    totalClients = json['total_clients'];
    activeClients = json['active_clients'];
    newThisMonth = json['new_this_month'];
    appointments = json['appointments'];
  }
  dynamic totalClients;
  dynamic activeClients;
  dynamic newThisMonth;
  dynamic appointments;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_clients'] = totalClients;
    map['active_clients'] = activeClients;
    map['new_this_month'] = newThisMonth;
    map['appointments'] = appointments;
    return map;
  }

}