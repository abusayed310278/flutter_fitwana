import 'dart:convert';
/// status : true
/// message : "Record found successfully"
/// data : [{"id":19,"title":"WorkoutTitle","description":"This is test description","level":"intermediate","duration":"50","duration_minutes":"50","type":"abs","equipment":"dumbbells","calories_burned":"500","is_premium":"0","instructions":null,"image_url":null,"thumbnail_url":"https://share.google/RoYKxQptQeuAkxU0g","created_at":"2025-10-22T08:11:31.000000Z","updated_at":"2025-10-22T08:11:31.000000Z","published_at":"2025-10-22 00:00:00","tips":null,"fitness_goals":"weightLoss","training_location":"home","health_conditions":"diabetes","gender_preference":"male","user_id":"160","exercises_count":"1","exercises":[{"id":18,"name":"Ayanna Pittman","description":"Necessitatibus paria","muscle_group":null,"difficulty":"beginner","equipment":null,"instructions":"Nostrum fuga Occaec,this is test","image_url":null,"video_url":"https://www.ryrik.me","tips":"Dolore dolor quis ad","equipment_needed":"Et deserunt in culpa","calories_per_rep_or_second":"30.00","status":"1","created_by":null,"created_at":"2025-10-16T12:10:14.000000Z","updated_at":"2025-10-22T10:51:26.000000Z","user_id":"160","pivot":{"workout_id":"19","exercise_id":"18","sets":"2","reps":"30","duration_seconds":"50","order":"1"}}]}]

CoachWorkoutListModel coachWorkoutListModelFromJson(String str) => CoachWorkoutListModel.fromJson(json.decode(str));
String coachWorkoutListModelToJson(CoachWorkoutListModel data) => json.encode(data.toJson());
class CoachWorkoutListModel {
  CoachWorkoutListModel({
      this.status, 
      this.message, 
      this.data,});

  CoachWorkoutListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(CoachWorkoutListData.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<CoachWorkoutListData>? data;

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

/// id : 19
/// title : "WorkoutTitle"
/// description : "This is test description"
/// level : "intermediate"
/// duration : "50"
/// duration_minutes : "50"
/// type : "abs"
/// equipment : "dumbbells"
/// calories_burned : "500"
/// is_premium : "0"
/// instructions : null
/// image_url : null
/// thumbnail_url : "https://share.google/RoYKxQptQeuAkxU0g"
/// created_at : "2025-10-22T08:11:31.000000Z"
/// updated_at : "2025-10-22T08:11:31.000000Z"
/// published_at : "2025-10-22 00:00:00"
/// tips : null
/// fitness_goals : "weightLoss"
/// training_location : "home"
/// health_conditions : "diabetes"
/// gender_preference : "male"
/// user_id : "160"
/// exercises_count : "1"
/// exercises : [{"id":18,"name":"Ayanna Pittman","description":"Necessitatibus paria","muscle_group":null,"difficulty":"beginner","equipment":null,"instructions":"Nostrum fuga Occaec,this is test","image_url":null,"video_url":"https://www.ryrik.me","tips":"Dolore dolor quis ad","equipment_needed":"Et deserunt in culpa","calories_per_rep_or_second":"30.00","status":"1","created_by":null,"created_at":"2025-10-16T12:10:14.000000Z","updated_at":"2025-10-22T10:51:26.000000Z","user_id":"160","pivot":{"workout_id":"19","exercise_id":"18","sets":"2","reps":"30","duration_seconds":"50","order":"1"}}]

CoachWorkoutListData dataFromJson(String str) => CoachWorkoutListData.fromJson(json.decode(str));
String dataToJson(CoachWorkoutListData data) => json.encode(data.toJson());
class CoachWorkoutListData {
  CoachWorkoutListData({
      this.id, 
      this.title, 
      this.description, 
      this.level, 
      this.duration, 
      this.durationMinutes, 
      this.type, 
      this.equipment, 
      this.caloriesBurned, 
      this.isPremium, 
      this.instructions, 
      this.imageUrl, 
      this.thumbnailUrl, 
      this.createdAt, 
      this.updatedAt, 
      this.publishedAt, 
      this.tips, 
      this.fitnessGoals, 
      this.trainingLocation, 
      this.healthConditions, 
      this.genderPreference, 
      this.userId, 
      this.exercisesCount, 
      this.exercises,});

  CoachWorkoutListData.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    level = json['level'];
    duration = json['duration'];
    durationMinutes = json['duration_minutes'];
    type = json['type'];
    equipment = json['equipment'];
    caloriesBurned = json['calories_burned'];
    isPremium = json['is_premium'];
    instructions = json['instructions'];
    imageUrl = json['image_url'];
    thumbnailUrl = json['thumbnail_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    publishedAt = json['published_at'];
    tips = json['tips'];
    fitnessGoals = json['fitness_goals'];
    trainingLocation = json['training_location'];
    healthConditions = json['health_conditions'];
    genderPreference = json['gender_preference'];
    userId = json['user_id'];
    exercisesCount = json['exercises_count'];
    if (json['exercises'] != null) {
      exercises = [];
      json['exercises'].forEach((v) {
        exercises?.add(Exercises.fromJson(v));
      });
    }
  }
  num? id;
  String? title;
  String? description;
  String? level;
  String? duration;
  String? durationMinutes;
  String? type;
  String? equipment;
  String? caloriesBurned;
  String? isPremium;
  dynamic instructions;
  dynamic imageUrl;
  String? thumbnailUrl;
  String? createdAt;
  String? updatedAt;
  String? publishedAt;
  dynamic tips;
  String? fitnessGoals;
  String? trainingLocation;
  String? healthConditions;
  String? genderPreference;
  String? userId;
  String? exercisesCount;
  List<Exercises>? exercises;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['description'] = description;
    map['level'] = level;
    map['duration'] = duration;
    map['duration_minutes'] = durationMinutes;
    map['type'] = type;
    map['equipment'] = equipment;
    map['calories_burned'] = caloriesBurned;
    map['is_premium'] = isPremium;
    map['instructions'] = instructions;
    map['image_url'] = imageUrl;
    map['thumbnail_url'] = thumbnailUrl;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['published_at'] = publishedAt;
    map['tips'] = tips;
    map['fitness_goals'] = fitnessGoals;
    map['training_location'] = trainingLocation;
    map['health_conditions'] = healthConditions;
    map['gender_preference'] = genderPreference;
    map['user_id'] = userId;
    map['exercises_count'] = exercisesCount;
    if (exercises != null) {
      map['exercises'] = exercises?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 18
/// name : "Ayanna Pittman"
/// description : "Necessitatibus paria"
/// muscle_group : null
/// difficulty : "beginner"
/// equipment : null
/// instructions : "Nostrum fuga Occaec,this is test"
/// image_url : null
/// video_url : "https://www.ryrik.me"
/// tips : "Dolore dolor quis ad"
/// equipment_needed : "Et deserunt in culpa"
/// calories_per_rep_or_second : "30.00"
/// status : "1"
/// created_by : null
/// created_at : "2025-10-16T12:10:14.000000Z"
/// updated_at : "2025-10-22T10:51:26.000000Z"
/// user_id : "160"
/// pivot : {"workout_id":"19","exercise_id":"18","sets":"2","reps":"30","duration_seconds":"50","order":"1"}

Exercises exercisesFromJson(String str) => Exercises.fromJson(json.decode(str));
String exercisesToJson(Exercises data) => json.encode(data.toJson());
class Exercises {
  Exercises({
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
      this.userId, 
      this.pivot,});

  Exercises.fromJson(dynamic json) {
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
    pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
  }
  num? id;
  String? name;
  String? description;
  dynamic muscleGroup;
  String? difficulty;
  dynamic equipment;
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
  Pivot? pivot;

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
    if (pivot != null) {
      map['pivot'] = pivot?.toJson();
    }
    return map;
  }

}

/// workout_id : "19"
/// exercise_id : "18"
/// sets : "2"
/// reps : "30"
/// duration_seconds : "50"
/// order : "1"

Pivot pivotFromJson(String str) => Pivot.fromJson(json.decode(str));
String pivotToJson(Pivot data) => json.encode(data.toJson());
class Pivot {
  Pivot({
      this.workoutId, 
      this.exerciseId, 
      this.sets, 
      this.reps, 
      this.durationSeconds, 
      this.order,});

  Pivot.fromJson(dynamic json) {
    workoutId = json['workout_id'];
    exerciseId = json['exercise_id'];
    sets = json['sets'];
    reps = json['reps'];
    durationSeconds = json['duration_seconds'];
    order = json['order'];
  }
  String? workoutId;
  String? exerciseId;
  String? sets;
  String? reps;
  String? durationSeconds;
  String? order;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['workout_id'] = workoutId;
    map['exercise_id'] = exerciseId;
    map['sets'] = sets;
    map['reps'] = reps;
    map['duration_seconds'] = durationSeconds;
    map['order'] = order;
    return map;
  }

}