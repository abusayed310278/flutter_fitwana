import 'dart:convert';
/// status : true
/// message : "Exercises fetched successfully"
/// data : [{"id":22,"name":"Pushups","description":"This is Pushups data","muscle_group":null,"difficulty":"beginner","equipment":"None","instructions":"This is instructions 1,This is instructions 2","image_url":null,"video_url":"https://YouTube.be/Jwv2iT2eaDc?si=M_jSLbg9h_pxf_61","tips":"This is Tip 1,This is Tip 2","equipment_needed":"None","calories_per_rep_or_second":"25.00","status":"1","created_by":null,"created_at":"2025-10-20T22:07:55.000000Z","updated_at":"2025-10-20T22:07:55.000000Z","user_id":"161"},{"id":21,"name":"situps","description":"Upper body strength exercise","muscle_group":null,"difficulty":"beginner","equipment":"None","instructions":"Keep your back straight,Keep your back straight","image_url":null,"video_url":"https://youtu.be/example","tips":"Keep your back straight,Keep your back straight","equipment_needed":"None","calories_per_rep_or_second":"0.50","status":"1","created_by":null,"created_at":"2025-10-20T21:36:36.000000Z","updated_at":"2025-10-20T21:36:36.000000Z","user_id":"161"},{"id":20,"name":"Squart","description":"Upper body strength exercise","muscle_group":null,"difficulty":"beginner","equipment":"None","instructions":"Keep your back straight,Keep your back straight","image_url":null,"video_url":"https://youtu.be/example","tips":"Keep your back straight,Keep your back straight","equipment_needed":"None","calories_per_rep_or_second":"0.50","status":"1","created_by":null,"created_at":"2025-10-20T21:34:41.000000Z","updated_at":"2025-10-20T21:34:41.000000Z","user_id":"161"}]

CoachExerciseListModel coachExerciseListModelFromJson(String str) => CoachExerciseListModel.fromJson(json.decode(str));
String coachExerciseListModelToJson(CoachExerciseListModel data) => json.encode(data.toJson());
class CoachExerciseListModel {
  CoachExerciseListModel({
      this.status, 
      this.message, 
      this.data,});

  CoachExerciseListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(CoachExerciseListData.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<CoachExerciseListData>? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 22
/// name : "Pushups"
/// description : "This is Pushups data"
/// muscle_group : null
/// difficulty : "beginner"
/// equipment : "None"
/// instructions : "This is instructions 1,This is instructions 2"
/// image_url : null
/// video_url : "https://YouTube.be/Jwv2iT2eaDc?si=M_jSLbg9h_pxf_61"
/// tips : "This is Tip 1,This is Tip 2"
/// equipment_needed : "None"
/// calories_per_rep_or_second : "25.00"
/// status : "1"
/// created_by : null
/// created_at : "2025-10-20T22:07:55.000000Z"
/// updated_at : "2025-10-20T22:07:55.000000Z"
/// user_id : "161"

CoachExerciseListData dataFromJson(String str) => CoachExerciseListData.fromJson(json.decode(str));
String dataToJson(CoachExerciseListData data) => json.encode(data.toJson());
class CoachExerciseListData {
  CoachExerciseListData({
      this.id, 
      this.name, 
      this.description, 
      this.muscleGroup, 
      this.difficulty, 
      this.equipment, 
      this.instructions, 
      this.imageUrl, 
      this.videoUrl, 
      this.tips, 
      this.equipmentNeeded, 
      this.caloriesPerRepOrSecond, 
      this.status, 
      this.createdBy, 
      this.createdAt, 
      this.updatedAt, 
      this.userId,});

  CoachExerciseListData.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    muscleGroup = json['muscle_group'];
    difficulty = json['difficulty'];
    equipment = json['equipment'];
    instructions = json['instructions'];
    imageUrl = json['image_url'];
    videoUrl = json['video_url'];
    tips = json['tips'];
    equipmentNeeded = json['equipment_needed'];
    caloriesPerRepOrSecond = json['calories_per_rep_or_second'];
    status = json['status'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userId = json['user_id'];
  }
  num? id;
  String? name;
  String? description;
  dynamic muscleGroup;
  String? difficulty;
  String? equipment;
  String? instructions;
  dynamic imageUrl;
  String? videoUrl;
  String? tips;
  String? equipmentNeeded;
  String? caloriesPerRepOrSecond;
  String? status;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;
  String? userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['muscle_group'] = muscleGroup;
    map['difficulty'] = difficulty;
    map['equipment'] = equipment;
    map['instructions'] = instructions;
    map['image_url'] = imageUrl;
    map['video_url'] = videoUrl;
    map['tips'] = tips;
    map['equipment_needed'] = equipmentNeeded;
    map['calories_per_rep_or_second'] = caloriesPerRepOrSecond;
    map['status'] = status;
    map['created_by'] = createdBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['user_id'] = userId;
    return map;
  }

}