import 'dart:convert';
/// status : true
/// message : "Record found successfully"
/// data : {"name":"Daniel","email":"daniel@example.com","avatar":"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","gender":"male","age":"35 years","member_since":"Sep 2025","goals":["improve_endurance","weight_loss"],"weight":"72.10","workout_completion_rate":null,"weight_last_5_months":[],"workout_adherence":[{"day":"Mon","adherence":0},{"day":"Tue","adherence":0},{"day":"Wed","adherence":0},{"day":"Thu","adherence":0},{"day":"Fri","adherence":0},{"day":"Sat","adherence":0},{"day":"Sun","adherence":0}]}

ActiveClientDetailModel activeClientDetailModelFromJson(String str) => ActiveClientDetailModel.fromJson(json.decode(str));
String activeClientDetailModelToJson(ActiveClientDetailModel data) => json.encode(data.toJson());
class ActiveClientDetailModel {
  ActiveClientDetailModel({
      this.status, 
      this.message, 
      this.data,});

  ActiveClientDetailModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? status;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

/// name : "Daniel"
/// email : "daniel@example.com"
/// avatar : "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80"
/// gender : "male"
/// age : "35 years"
/// member_since : "Sep 2025"
/// goals : ["improve_endurance","weight_loss"]
/// weight : "72.10"
/// workout_completion_rate : null
/// weight_last_5_months : []
/// workout_adherence : [{"day":"Mon","adherence":0},{"day":"Tue","adherence":0},{"day":"Wed","adherence":0},{"day":"Thu","adherence":0},{"day":"Fri","adherence":0},{"day":"Sat","adherence":0},{"day":"Sun","adherence":0}]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      this.name, 
      this.email, 
      this.phone,
      this.avatar,
      this.gender, 
      this.age, 
      this.memberSince,
      this.goals, 
      this.weight, 
      this.workoutCompletionRate, 
      this.weightLast5Months, 
      this.workoutAdherence,});

  Data.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    avatar = json['avatar'];
    gender = json['gender'];
    age = json['age'];
    memberSince = json['member_since'];
    goals = json['goals'] != null ? json['goals'].cast<String>() : [];
    weight = json['weight'];
    workoutCompletionRate = json['workout_completion_rate'];
    if (json['weight_last_5_months'] != null) {
      weightLast5Months = [];
      json['weight_last_5_months'].forEach((v) {
        weightLast5Months?.add(WeightLast5Months.fromJson(v));
      });
    }
    if (json['workout_adherence'] != null) {
      workoutAdherence = [];
      json['workout_adherence'].forEach((v) {
        workoutAdherence?.add(WorkoutAdherence.fromJson(v));
      });
    }
  }
  String? name;
  String? email;
  dynamic phone;
  String? avatar;
  String? gender;
  String? age;
  String? memberSince;
  List<String>? goals;
  String? weight;
  dynamic workoutCompletionRate;
  List<WeightLast5Months>? weightLast5Months;
  List<WorkoutAdherence>? workoutAdherence;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['email'] = email;
    map['phone'] = phone;
    map['avatar'] = avatar;
    map['gender'] = gender;
    map['age'] = age;
    map['member_since'] = memberSince;
    map['goals'] = goals;
    map['weight'] = weight;
    map['workout_completion_rate'] = workoutCompletionRate;
    if (weightLast5Months != null) {
      map['weight_last_5_months'] = weightLast5Months?.map((v) => v.toJson()).toList();
    }
    if (workoutAdherence != null) {
      map['workout_adherence'] = workoutAdherence?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// day : "Mon"
/// adherence : 0

WorkoutAdherence workoutAdherenceFromJson(String str) => WorkoutAdherence.fromJson(json.decode(str));
String workoutAdherenceToJson(WorkoutAdherence data) => json.encode(data.toJson());
class WorkoutAdherence {
  WorkoutAdherence({
      this.day, 
      this.adherence,});

  WorkoutAdherence.fromJson(dynamic json) {
    day = json['day'];
    adherence = json['adherence'];
  }
  String? day;
  num? adherence;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['day'] = day;
    map['adherence'] = adherence;
    return map;
  }

}

/// month : "Jun 2025"
/// weight : 76.2

WeightLast5Months weightLast5MonthsFromJson(String str) => WeightLast5Months.fromJson(json.decode(str));
String weightLast5MonthsToJson(WeightLast5Months data) => json.encode(data.toJson());
class WeightLast5Months {
  WeightLast5Months({
    this.month,
    this.weight,});

  WeightLast5Months.fromJson(dynamic json) {
    month = json['month'];
    weight = json['weight'];
  }
  String? month;
  dynamic weight;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['month'] = month;
    map['weight'] = weight;
    return map;
  }

}