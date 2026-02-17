import 'dart:convert';
/// status : true
/// message : "Today's workouts"
/// todayWorkouts : [{"assignment_id":49,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"1","status":"pending","progress_percent":0,"started_at":null,"completed_at":null,"workout":{"id":3,"title":"Lower Body Power","description":"Intensive lower body workout targeting legs and glutes for strength and power.","type":"strength","level":"intermediate","duration":"40","calories_burned":"350","equipment":"barbell","instructions":"Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null,"exercises":[{"id":5,"name":"Squats","description":"Fundamental lower body exercise for legs and glutes","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand with feet shoulder-width apart, lower hips back and down, return to standing","tips":null,"order":"1","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":6,"name":"Lunges","description":"Unilateral leg exercise for strength and balance","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Step forward into lunge position, lower back knee toward ground, return to start","tips":null,"order":"2","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":7,"name":"Deadlifts","description":"Compound exercise targeting posterior chain","muscle_group":"legs","difficulty":"advanced","equipment":"barbell","instructions":"Stand with barbell over feet, hinge at hips to lower bar, drive hips forward to stand","tips":null,"order":"3","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":8,"name":"Calf Raises","description":"Isolation exercise for calf muscles","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand on balls of feet, raise heels as high as possible, lower slowly","tips":null,"order":"4","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null}]}},{"assignment_id":50,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"2","status":"pending","progress_percent":0,"started_at":null,"completed_at":null,"workout":{"id":7,"title":"Advanced Full Body Challenge","description":"Comprehensive advanced workout challenging all major muscle groups.","type":"strength","level":"advanced","duration":"60","calories_burned":"450","equipment":"dumbbells","instructions":"Perform 5 sets of 5-8 reps for strength exercises, 3 sets of 10 for burpees. Rest 2-3 minutes between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null,"exercises":[{"id":7,"name":"Deadlifts","description":"Compound exercise targeting posterior chain","muscle_group":"legs","difficulty":"advanced","equipment":"barbell","instructions":"Stand with barbell over feet, hinge at hips to lower bar, drive hips forward to stand","tips":null,"order":"1","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":2,"name":"Pull-ups","description":"Upper body pulling exercise targeting back and biceps","muscle_group":"back","difficulty":"intermediate","equipment":"pull-up bar","instructions":"Hang from bar with arms extended, pull body up until chin passes bar","tips":null,"order":"2","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":3,"name":"Dumbbell Bench Press","description":"Chest exercise using dumbbells for resistance","muscle_group":"chest","difficulty":"intermediate","equipment":"dumbbells","instructions":"Lie on bench, press dumbbells from chest level to full arm extension","tips":null,"order":"3","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":14,"name":"Burpees","description":"High-intensity full body exercise","muscle_group":"cardio","difficulty":"advanced","equipment":"none","instructions":"From standing, drop to squat, jump back to plank, do push-up, jump feet to squat, jump up","tips":null,"order":"4","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null}]}},{"assignment_id":51,"scheduled_for":"2025-10-03T00:00:00.000000Z","sequence":"3","status":"pending","progress_percent":0,"started_at":null,"completed_at":null,"workout":{"id":5,"title":"HIIT Cardio Blast","description":"High-intensity interval training to boost cardiovascular fitness and burn calories.","type":"cardio","level":"advanced","duration":"20","calories_burned":"250","equipment":"none","instructions":"Work for 40 seconds, rest for 20 seconds. Complete 5 rounds with 2 minutes rest between rounds.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null,"exercises":[{"id":14,"name":"Burpees","description":"High-intensity full body exercise","muscle_group":"cardio","difficulty":"advanced","equipment":"none","instructions":"From standing, drop to squat, jump back to plank, do push-up, jump feet to squat, jump up","tips":null,"order":"1","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":12,"name":"Mountain Climbers","description":"Dynamic core and cardio exercise","muscle_group":"core","difficulty":"intermediate","equipment":"none","instructions":"Start in plank, alternate bringing knees to chest in running motion","tips":null,"order":"2","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":13,"name":"Jumping Jacks","description":"Full body cardio exercise","muscle_group":"cardio","difficulty":"beginner","equipment":"none","instructions":"Jump while spreading legs and raising arms overhead, return to start","tips":null,"order":"3","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":15,"name":"High Knees","description":"Cardio exercise focusing on leg drive","muscle_group":"cardio","difficulty":"beginner","equipment":"none","instructions":"Run in place bringing knees up toward chest as high as possible","tips":null,"order":"4","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null}]}}]

TodayWorkoutModel todayWorkoutModelFromJson(String str) => TodayWorkoutModel.fromJson(json.decode(str));
String todayWorkoutModelToJson(TodayWorkoutModel data) => json.encode(data.toJson());
class TodayWorkoutModel {
  TodayWorkoutModel({
      this.status, 
      this.message, 
      this.todayWorkouts,});

  TodayWorkoutModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['todayWorkouts'] != null) {
      todayWorkouts = [];
      json['todayWorkouts'].forEach((v) {
        todayWorkouts?.add(TodayWorkouts.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<TodayWorkouts>? todayWorkouts;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (todayWorkouts != null) {
      map['todayWorkouts'] = todayWorkouts?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// assignment_id : 49
/// scheduled_for : "2025-10-03T00:00:00.000000Z"
/// sequence : "1"
/// status : "pending"
/// progress_percent : 0
/// started_at : null
/// completed_at : null
/// workout : {"id":3,"title":"Lower Body Power","description":"Intensive lower body workout targeting legs and glutes for strength and power.","type":"strength","level":"intermediate","duration":"40","calories_burned":"350","equipment":"barbell","instructions":"Perform 4 sets of 6-10 reps for each exercise. Rest 90 seconds between sets.","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","tips":null,"exercises":[{"id":5,"name":"Squats","description":"Fundamental lower body exercise for legs and glutes","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand with feet shoulder-width apart, lower hips back and down, return to standing","tips":null,"order":"1","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":6,"name":"Lunges","description":"Unilateral leg exercise for strength and balance","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Step forward into lunge position, lower back knee toward ground, return to start","tips":null,"order":"2","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":7,"name":"Deadlifts","description":"Compound exercise targeting posterior chain","muscle_group":"legs","difficulty":"advanced","equipment":"barbell","instructions":"Stand with barbell over feet, hinge at hips to lower bar, drive hips forward to stand","tips":null,"order":"3","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":8,"name":"Calf Raises","description":"Isolation exercise for calf muscles","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand on balls of feet, raise heels as high as possible, lower slowly","tips":null,"order":"4","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null}]}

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
  num? assignmentId;
  String? scheduledFor;
  String? sequence;
  String? status;
  num? progressPercent;
  dynamic startedAt;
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
/// exercises : [{"id":5,"name":"Squats","description":"Fundamental lower body exercise for legs and glutes","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand with feet shoulder-width apart, lower hips back and down, return to standing","tips":null,"order":"1","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":6,"name":"Lunges","description":"Unilateral leg exercise for strength and balance","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Step forward into lunge position, lower back knee toward ground, return to start","tips":null,"order":"2","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":7,"name":"Deadlifts","description":"Compound exercise targeting posterior chain","muscle_group":"legs","difficulty":"advanced","equipment":"barbell","instructions":"Stand with barbell over feet, hinge at hips to lower bar, drive hips forward to stand","tips":null,"order":"3","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null},{"id":8,"name":"Calf Raises","description":"Isolation exercise for calf muscles","muscle_group":"legs","difficulty":"beginner","equipment":"none","instructions":"Stand on balls of feet, raise heels as high as possible, lower slowly","tips":null,"order":"4","sets":"3","reps":"12","duration_seconds":null,"equipment_needed":null,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","video_url":null,"status":"pending","actual_seconds":null,"started_at":null,"completed_at":null}]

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
      this.tips, 
      this.exercises,});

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
  String? type;
  String? level;
  String? duration;
  String? caloriesBurned;
  String? equipment;
  String? instructions;
  String? imageUrl;
  dynamic tips;
  List<Exercises>? exercises;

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
    if (exercises != null) {
      map['exercises'] = exercises?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 5
/// name : "Squats"
/// description : "Fundamental lower body exercise for legs and glutes"
/// muscle_group : "legs"
/// difficulty : "beginner"
/// equipment : "none"
/// instructions : "Stand with feet shoulder-width apart, lower hips back and down, return to standing"
/// tips : null
/// order : "1"
/// sets : "3"
/// reps : "12"
/// duration_seconds : null
/// equipment_needed : null
/// image_url : "https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80"
/// video_url : null
/// status : "pending"
/// actual_seconds : null
/// started_at : null
/// completed_at : null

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
      this.tips, 
      this.order, 
      this.sets, 
      this.reps, 
      this.durationSeconds, 
      this.equipmentNeeded, 
      this.imageUrl, 
      this.videoUrl, 
      this.status, 
      this.actualSeconds, 
      this.startedAt, 
      this.completedAt,});

  Exercises.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    muscleGroup = json['muscle_group'];
    difficulty = json['difficulty'];
    equipment = json['equipment'];
    instructions = json['instructions'];
    tips = json['tips'];
    order = json['order'];
    sets = json['sets'];
    reps = json['reps'];
    durationSeconds = json['duration_seconds'];
    equipmentNeeded = json['equipment_needed'];
    imageUrl = json['image_url'];
    videoUrl = json['video_url'];
    status = json['status'];
    actualSeconds = json['actual_seconds'];
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
  }
  num? id;
  String? name;
  String? description;
  String? muscleGroup;
  String? difficulty;
  String? equipment;
  String? instructions;
  dynamic tips;
  String? order;
  String? sets;
  String? reps;
  dynamic durationSeconds;
  dynamic equipmentNeeded;
  String? imageUrl;
  dynamic videoUrl;
  String? status;
  dynamic actualSeconds;
  dynamic startedAt;
  dynamic completedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['muscle_group'] = muscleGroup;
    map['difficulty'] = difficulty;
    map['equipment'] = equipment;
    map['instructions'] = instructions;
    map['tips'] = tips;
    map['order'] = order;
    map['sets'] = sets;
    map['reps'] = reps;
    map['duration_seconds'] = durationSeconds;
    map['equipment_needed'] = equipmentNeeded;
    map['image_url'] = imageUrl;
    map['video_url'] = videoUrl;
    map['status'] = status;
    map['actual_seconds'] = actualSeconds;
    map['started_at'] = startedAt;
    map['completed_at'] = completedAt;
    return map;
  }

}