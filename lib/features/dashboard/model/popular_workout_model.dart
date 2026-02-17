import 'dart:convert';
/// success : true
/// message : "Dashboard data"
/// today_workouts : [{"assignment_id":49,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"1","status":"started","progress_percent":75,"started_at":"2025-10-03T15:32:59.000000Z","completed_at":null,"workout":{"id":3,"title":"Lower Body Power","description":"Intensive lower body workout targeting legs and glutes for strength and power.","type":"strength","level":"intermediate","duration":"40","calories_burned":"350","equipment":"barbell","instructions":"Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null}},{"assignment_id":50,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"2","status":"pending","progress_percent":0,"started_at":null,"completed_at":null,"workout":{"id":7,"title":"Advanced Full Body Challenge","description":"Comprehensive advanced workout challenging all major muscle groups.","type":"strength","level":"advanced","duration":"60","calories_burned":"450","equipment":"dumbbells","instructions":"Perform 5 sets of 5-8 reps for strength exercises, 3 sets of 10 for burpees. Rest 2-3 minutes between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null}},{"assignment_id":51,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"3","status":"pending","progress_percent":0,"started_at":null,"completed_at":null,"workout":{"id":5,"title":"HIIT Cardio Blast","description":"High-intensity interval training to boost cardiovascular fitness and burn calories.","type":"cardio","level":"advanced","duration":"20","calories_burned":"250","equipment":"none","instructions":"Work for 40 seconds, rest for 20 seconds. Complete 5 rounds with 2 minutes rest between rounds.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null}}]
/// popular_workouts : [{"id":10,"title":"slkdhf","description":"<p>ljpl</p>","type":"cardio","level":"advanced","duration":"23","calories_burned":"2","equipment":"yoga_mat","instructions":null,"image_url":null,"tips":null},{"id":9,"title":"testing","description":"<p>.kjk</p>","type":"cardio","level":"intermediate","duration":"3","calories_burned":"34","equipment":"barbell","instructions":null,"image_url":null,"tips":null},{"id":7,"title":"Advanced Full Body Challenge","description":"Comprehensive advanced workout challenging all major muscle groups.","type":"strength","level":"advanced","duration":"60","calories_burned":"450","equipment":"dumbbells","instructions":"Perform 5 sets of 5-8 reps for strength exercises, 3 sets of 10 for burpees. Rest 2-3 minutes between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null},{"id":5,"title":"HIIT Cardio Blast","description":"High-intensity interval training to boost cardiovascular fitness and burn calories.","type":"cardio","level":"advanced","duration":"20","calories_burned":"250","equipment":"none","instructions":"Work for 40 seconds, rest for 20 seconds. Complete 5 rounds with 2 minutes rest between rounds.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null},{"id":3,"title":"Lower Body Power","description":"Intensive lower body workout targeting legs and glutes for strength and power.","type":"strength","level":"intermediate","duration":"40","calories_burned":"350","equipment":"barbell","instructions":"Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null}]

PopularWorkoutModel popularWorkoutModelFromJson(String str) => PopularWorkoutModel.fromJson(json.decode(str));
String popularWorkoutModelToJson(PopularWorkoutModel data) => json.encode(data.toJson());
class PopularWorkoutModel {
  PopularWorkoutModel({
      this.success, 
      this.message, 
      this.todayWorkouts, 
      this.popularWorkouts,});

  PopularWorkoutModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['today_workouts'] != null) {
      todayWorkouts = [];
      json['today_workouts'].forEach((v) {
        todayWorkouts?.add(TodayWorkouts.fromJson(v));
      });
    }
    if (json['popular_workouts'] != null) {
      popularWorkouts = [];
      json['popular_workouts'].forEach((v) {
        popularWorkouts?.add(PopularWorkouts.fromJson(v));
      });
    }
  }
  bool? success;
  String? message;
  List<TodayWorkouts>? todayWorkouts;
  List<PopularWorkouts>? popularWorkouts;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (todayWorkouts != null) {
      map['today_workouts'] = todayWorkouts?.map((v) => v.toJson()).toList();
    }
    if (popularWorkouts != null) {
      map['popular_workouts'] = popularWorkouts?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 10
/// title : "slkdhf"
/// description : "<p>ljpl</p>"
/// type : "cardio"
/// level : "advanced"
/// duration : "23"
/// calories_burned : "2"
/// equipment : "yoga_mat"
/// instructions : null
/// image_url : null
/// tips : null

PopularWorkouts popularWorkoutsFromJson(String str) => PopularWorkouts.fromJson(json.decode(str));
String popularWorkoutsToJson(PopularWorkouts data) => json.encode(data.toJson());
class PopularWorkouts {
  PopularWorkouts({
      this.id, 
      this.title, 
      this.description, 
      this.type, 
      this.level, 
      this.duration, 
      this.caloriesBurned, 
      this.equipment, 
      this.instructions, 
      this.imageUrl, 
      this.tips,});

  PopularWorkouts.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    type = json['type'];
    level = json['level'];
    duration = json['duration'];
    caloriesBurned = json['calories_burned'];
    equipment = json['equipment'];
    instructions = json['instructions'];
    imageUrl = json['image_url'];
    tips = json['tips'];
  }
  dynamic id;
  String? title;
  String? description;
  String? type;
  String? level;
  String? duration;
  String? caloriesBurned;
  String? equipment;
  dynamic instructions;
  dynamic imageUrl;
  dynamic tips;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['description'] = description;
    map['type'] = type;
    map['level'] = level;
    map['duration'] = duration;
    map['calories_burned'] = caloriesBurned;
    map['equipment'] = equipment;
    map['instructions'] = instructions;
    map['image_url'] = imageUrl;
    map['tips'] = tips;
    return map;
  }

}

/// assignment_id : 49
/// scheduled_for : "2025-10-03T00:00:00.000000Z"
/// sequence : "1"
/// status : "started"
/// progress_percent : 75
/// started_at : "2025-10-03T15:32:59.000000Z"
/// completed_at : null
/// workout : {"id":3,"title":"Lower Body Power","description":"Intensive lower body workout targeting legs and glutes for strength and power.","type":"strength","level":"intermediate","duration":"40","calories_burned":"350","equipment":"barbell","instructions":"Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null}

TodayWorkouts todayWorkoutsFromJson(String str) => TodayWorkouts.fromJson(json.decode(str));
String todayWorkoutsToJson(TodayWorkouts data) => json.encode(data.toJson());
class TodayWorkouts {
  TodayWorkouts({
      this.assignmentId, 
      this.scheduledFor, 
      this.sequence, 
      this.status, 
      this.progressPercent, 
      this.startedAt, 
      this.completedAt, 
      this.workout,});

  TodayWorkouts.fromJson(dynamic json) {
    assignmentId = json['assignment_id'];
    scheduledFor = json['scheduled_for'];
    sequence = json['sequence'];
    status = json['status'];
    progressPercent = json['progress_percent'];
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
    workout = json['workout'] != null ? Workout.fromJson(json['workout']) : null;
  }
  dynamic assignmentId;
  String? scheduledFor;
  String? sequence;
  String? status;
  dynamic progressPercent;
  String? startedAt;
  dynamic completedAt;
  Workout? workout;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['assignment_id'] = assignmentId;
    map['scheduled_for'] = scheduledFor;
    map['sequence'] = sequence;
    map['status'] = status;
    map['progress_percent'] = progressPercent;
    map['started_at'] = startedAt;
    map['completed_at'] = completedAt;
    if (workout != null) {
      map['workout'] = workout?.toJson();
    }
    return map;
  }

}

/// id : 3
/// title : "Lower Body Power"
/// description : "Intensive lower body workout targeting legs and glutes for strength and power."
/// type : "strength"
/// level : "intermediate"
/// duration : "40"
/// calories_burned : "350"
/// equipment : "barbell"
/// instructions : "Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets."
/// image_url : "https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80"
/// tips : null

Workout workoutFromJson(String str) => Workout.fromJson(json.decode(str));
String workoutToJson(Workout data) => json.encode(data.toJson());
class Workout {
  Workout({
      this.id, 
      this.title, 
      this.description, 
      this.type, 
      this.level, 
      this.duration, 
      this.caloriesBurned, 
      this.equipment, 
      this.instructions, 
      this.imageUrl, 
      this.tips,});

  Workout.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    type = json['type'];
    level = json['level'];
    duration = json['duration'];
    caloriesBurned = json['calories_burned'];
    equipment = json['equipment'];
    instructions = json['instructions'];
    imageUrl = json['image_url'];
    tips = json['tips'];
  }
  dynamic id;
  String? title;
  String? description;
  String? type;
  String? level;
  String? duration;
  String? caloriesBurned;
  String? equipment;
  String? instructions;
  String? imageUrl;
  dynamic tips;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['description'] = description;
    map['type'] = type;
    map['level'] = level;
    map['duration'] = duration;
    map['calories_burned'] = caloriesBurned;
    map['equipment'] = equipment;
    map['instructions'] = instructions;
    map['image_url'] = imageUrl;
    map['tips'] = tips;
    return map;
  }

}