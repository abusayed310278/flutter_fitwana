import 'dart:convert';
/// success : true
/// message : "Login successful"
/// data : {"user":{"id":45,"name":"Adil Shehbaz","email":"adilshehbaz777@gmail.com","email_verified_at":"2025-10-02T10:08:52.000000Z","profile_photo_url":"https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg","roles":["customer"],"created_at":"2025-10-02T10:08:52.000000Z","profile":{"id":31,"user_id":"45","username":"Adil Shehbaz_45","gender":"male","date_of_birth":"2000-09-26T00:00:00.000000Z","health_conditions":null,"preferred_workout_types":null,"training_location":null,"fitness_goals":null,"training_level":null,"weekly_training_objective":null,"equipment_availability":null,"nutrition_knowledge_level":null,"preferred_recipe_type":null,"weight_kg":"120.00","height_cm":"250.00","profile_image_url":"https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg","created_at":"2025-10-02T10:11:04.000000Z","updated_at":"2025-10-02T10:35:34.000000Z"}},"access_token":"eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIwMTk5MjYxNS1hYWFlLTcxOWYtYTkyZS1lYWZjZjhiNTEwMmEiLCJqdGkiOiIzNzczODU4MDE3Y2ZjN2UxMWVkZWY0ZWM0MzZmODU0NDhiNzZkNWExNTFhOGE0ODNjYzE2MzRlZjJiZmQ2MjdkYTUxNzU3ZGJmMDRkYzQzZCIsImlhdCI6MTc1OTkwOTMxNy40ODgwNzQsIm5iZiI6MTc1OTkwOTMxNy40ODgwNzcsImV4cCI6MTc3NTYzNDExNy40NzQxMTMsInN1YiI6IjQ1Iiwic2NvcGVzIjpbXX0.YByo_KVHGQYgjV_It58F46neJeDSW45MAp26oDKRqUXQ2wLtvFyGevWRq53Sk4cq0qmYTPs3w_Dp5OKvPO_nFE90kCaFn520gfD9ad08F7NliufqYIj8twpruLECGgwP-cDbHOfKoKabYWIWRE5GrN5dMPubN5GG6CV_W012LuK5lFQDbPgn0nVPHQTTn_B12LMBg7CxXrCGLWnuLcrGqUlfomx2Z6ks2seWW21Jh_Dfc_cAgr__oqZ7tIJO84BQalXb8iZqjUakIqp2wt5kQkXFeMvqPtGYtnHDImaNConwf8bxPXExbbsg1HcoPLnYED8SxMbVC6qL_eBr9FgwAW69fqdY0JDEsoEZN4wGDp94mX8b2A3BDtGVghB_dwux3rFUzHCGkwAj4HQLHpy-qz1MUlM8xM_-g5WO4bPbZcPoWgwk47oX4XC5d1U2vOwoNCHcoghONkXIPBhsnlm0IfJFM41XrUyIuif-arskU3lj1LI9uk4fGhcKWeILf9On4Rp6jPY8-DSmAdMVolfhB284jGTA4vmjg0Rf1T2EXjFCRm7nwfknBIG0-reH-9-93rOyZE2y--jR8exaTKmvhWZR4ktE5pQa8pTG00vgg2tKEnmqikw9U5vzsN0EfCZol19ANagAypYQXmQ0Y2Eq4v9z6ceRiVi4OImAHXGyv6Q","token_type":"Bearer","expires_at":"2026-04-08T07:41:57.000000Z","onboarding_completed":true}

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));
String userModelToJson(UserModel data) => json.encode(data.toJson());
class UserModel {
  UserModel({
    this.success,
    this.message,
    this.data,});

  UserModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

/// user : {"id":45,"name":"Adil Shehbaz","email":"adilshehbaz777@gmail.com","email_verified_at":"2025-10-02T10:08:52.000000Z","profile_photo_url":"https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg","roles":["customer"],"created_at":"2025-10-02T10:08:52.000000Z","profile":{"id":31,"user_id":"45","username":"Adil Shehbaz_45","gender":"male","date_of_birth":"2000-09-26T00:00:00.000000Z","health_conditions":null,"preferred_workout_types":null,"training_location":null,"fitness_goals":null,"training_level":null,"weekly_training_objective":null,"equipment_availability":null,"nutrition_knowledge_level":null,"preferred_recipe_type":null,"weight_kg":"120.00","height_cm":"250.00","profile_image_url":"https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg","created_at":"2025-10-02T10:11:04.000000Z","updated_at":"2025-10-02T10:35:34.000000Z"}}
/// access_token : "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIwMTk5MjYxNS1hYWFlLTcxOWYtYTkyZS1lYWZjZjhiNTEwMmEiLCJqdGkiOiIzNzczODU4MDE3Y2ZjN2UxMWVkZWY0ZWM0MzZmODU0NDhiNzZkNWExNTFhOGE0ODNjYzE2MzRlZjJiZmQ2MjdkYTUxNzU3ZGJmMDRkYzQzZCIsImlhdCI6MTc1OTkwOTMxNy40ODgwNzQsIm5iZiI6MTc1OTkwOTMxNy40ODgwNzcsImV4cCI6MTc3NTYzNDExNy40NzQxMTMsInN1YiI6IjQ1Iiwic2NvcGVzIjpbXX0.YByo_KVHGQYgjV_It58F46neJeDSW45MAp26oDKRqUXQ2wLtvFyGevWRq53Sk4cq0qmYTPs3w_Dp5OKvPO_nFE90kCaFn520gfD9ad08F7NliufqYIj8twpruLECGgwP-cDbHOfKoKabYWIWRE5GrN5dMPubN5GG6CV_W012LuK5lFQDbPgn0nVPHQTTn_B12LMBg7CxXrCGLWnuLcrGqUlfomx2Z6ks2seWW21Jh_Dfc_cAgr__oqZ7tIJO84BQalXb8iZqjUakIqp2wt5kQkXFeMvqPtGYtnHDImaNConwf8bxPXExbbsg1HcoPLnYED8SxMbVC6qL_eBr9FgwAW69fqdY0JDEsoEZN4wGDp94mX8b2A3BDtGVghB_dwux3rFUzHCGkwAj4HQLHpy-qz1MUlM8xM_-g5WO4bPbZcPoWgwk47oX4XC5d1U2vOwoNCHcoghONkXIPBhsnlm0IfJFM41XrUyIuif-arskU3lj1LI9uk4fGhcKWeILf9On4Rp6jPY8-DSmAdMVolfhB284jGTA4vmjg0Rf1T2EXjFCRm7nwfknBIG0-reH-9-93rOyZE2y--jR8exaTKmvhWZR4ktE5pQa8pTG00vgg2tKEnmqikw9U5vzsN0EfCZol19ANagAypYQXmQ0Y2Eq4v9z6ceRiVi4OImAHXGyv6Q"
/// token_type : "Bearer"
/// expires_at : "2026-04-08T07:41:57.000000Z"
/// onboarding_completed : true

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
    this.user,
    this.accessToken,
    this.tokenType,
    this.expiresAt,
    this.onboardingCompleted,});

  Data.fromJson(dynamic json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    accessToken = json['access_token'];
    tokenType = json['token_type'];
    expiresAt = json['expires_at'];
    onboardingCompleted = json['onboarding_completed'];
  }
  User? user;
  String? accessToken;
  String? tokenType;
  String? expiresAt;
  bool? onboardingCompleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['access_token'] = accessToken;
    map['token_type'] = tokenType;
    map['expires_at'] = expiresAt;
    map['onboarding_completed'] = onboardingCompleted;
    return map;
  }

}

/// id : 45
/// name : "Adil Shehbaz"
/// email : "adilshehbaz777@gmail.com"
/// email_verified_at : "2025-10-02T10:08:52.000000Z"
/// profile_photo_url : "https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg"
/// roles : ["customer"]
/// created_at : "2025-10-02T10:08:52.000000Z"
/// profile : {"id":31,"user_id":"45","username":"Adil Shehbaz_45","gender":"male","date_of_birth":"2000-09-26T00:00:00.000000Z","health_conditions":null,"preferred_workout_types":null,"training_location":null,"fitness_goals":null,"training_level":null,"weekly_training_objective":null,"equipment_availability":null,"nutrition_knowledge_level":null,"preferred_recipe_type":null,"weight_kg":"120.00","height_cm":"250.00","profile_image_url":"https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg","created_at":"2025-10-02T10:11:04.000000Z","updated_at":"2025-10-02T10:35:34.000000Z"}

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());
class User {
  User({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.emailVerifiedAt,
    this.profilePhotoUrl,
    this.roles,
    this.createdAt,
    this.profile,});

  User.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    profilePhotoUrl = json['profile_photo_url'];
    roles = json['roles'] != null ? json['roles'].cast<String>() : [];
    role = json['role'] ?? "";
    createdAt = json['created_at'];
    profile = json['profile'] != null ? Profile.fromJson(json['profile']) : null;
  }
  num? id;
  String? name;
  String? email;
  dynamic phone;
  String? emailVerifiedAt;
  String? profilePhotoUrl;
  List<String>? roles;
  String? createdAt;
  String? role;
  Profile? profile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['phone'] = phone;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['profile_photo_url'] = profilePhotoUrl;
    map['roles'] = roles;
    map['role'] = role;
    map['created_at'] = createdAt;
    if (profile != null) {
      map['profile'] = profile?.toJson();
    }
    return map;
  }

}

/// id : 31
/// user_id : "45"
/// username : "Adil Shehbaz_45"
/// gender : "male"
/// date_of_birth : "2000-09-26T00:00:00.000000Z"
/// health_conditions : null
/// preferred_workout_types : null
/// training_location : null
/// fitness_goals : null
/// training_level : null
/// weekly_training_objective : null
/// equipment_availability : null
/// nutrition_knowledge_level : null
/// preferred_recipe_type : null
/// weight_kg : "120.00"
/// height_cm : "250.00"
/// profile_image_url : "https://fitw.devdioxide.com/uploads/images/profile-photos/1759401320_scaled_1000048477.jpg"
/// created_at : "2025-10-02T10:11:04.000000Z"
/// updated_at : "2025-10-02T10:35:34.000000Z"

Profile profileFromJson(String str) => Profile.fromJson(json.decode(str));
String profileToJson(Profile data) => json.encode(data.toJson());
class Profile {
  Profile({
    this.id,
    this.userId,
    this.username,
    this.gender,
    this.dateOfBirth,
    this.healthConditions,
    this.preferredWorkoutTypes,
    this.trainingLocation,
    this.fitnessGoals,
    this.trainingLevel,
    this.weeklyTrainingObjective,
    this.equipmentAvailability,
    this.nutritionKnowledgeLevel,
    this.preferredRecipeType,
    this.weightKg,
    this.heightCm,
    this.profileImageUrl,
    this.createdAt,
    this.updatedAt,});

  Profile.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id']?.toString();
    username = json['username'];
    gender = json['gender'];
    dateOfBirth = json['date_of_birth']?.toString();
    healthConditions = json['health_conditions'];
    preferredWorkoutTypes = json['preferred_workout_types'];
    trainingLocation = json['training_location'];
    fitnessGoals = json['fitness_goals'];
    trainingLevel = json['training_level'];
    weeklyTrainingObjective = json['weekly_training_objective'];
    equipmentAvailability = json['equipment_availability'];
    nutritionKnowledgeLevel = json['nutrition_knowledge_level'];
    preferredRecipeType = json['preferred_recipe_type'];
    weightKg = json['weight_kg']?.toString();
    heightCm = json['height_cm']?.toString();
    profileImageUrl = json['profile_image_url'];
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }
  num? id;
  String? userId;
  String? username;
  String? gender;
  String? dateOfBirth;
  dynamic healthConditions;
  dynamic preferredWorkoutTypes;
  dynamic trainingLocation;
  dynamic fitnessGoals;
  dynamic trainingLevel;
  dynamic weeklyTrainingObjective;
  dynamic equipmentAvailability;
  dynamic nutritionKnowledgeLevel;
  dynamic preferredRecipeType;
  String? weightKg;
  String? heightCm;
  String? profileImageUrl;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['username'] = username;
    map['gender'] = gender;
    map['date_of_birth'] = dateOfBirth;
    map['health_conditions'] = healthConditions;
    map['preferred_workout_types'] = preferredWorkoutTypes;
    map['training_location'] = trainingLocation;
    map['fitness_goals'] = fitnessGoals;
    map['training_level'] = trainingLevel;
    map['weekly_training_objective'] = weeklyTrainingObjective;
    map['equipment_availability'] = equipmentAvailability;
    map['nutrition_knowledge_level'] = nutritionKnowledgeLevel;
    map['preferred_recipe_type'] = preferredRecipeType;
    map['weight_kg'] = weightKg;
    map['height_cm'] = heightCm;
    map['profile_image_url'] = profileImageUrl;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

/// Login request model
class LoginRequest {
  final String email;
  final String password;
  final String deviceName;

  LoginRequest({
    required this.email,
    required this.password,
    required this.deviceName,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'device_name': deviceName,
    };
  }
}

/// Registration request model
class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;
  final String deviceName;
  final bool termsAccepted;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.deviceName,
    required this.termsAccepted,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'device_name': deviceName,
      'terms_accepted': termsAccepted,
    };
  }
}

/// Social login request model
class SocialLoginRequest {
  final String provider;
  final String socialId;
  final String email;
  final String name;
  final String deviceName;

  SocialLoginRequest({
    required this.provider,
    required this.socialId,
    required this.email,
    required this.name,
    required this.deviceName,
  });

  Map<String, dynamic> toJson() {
    return {
      'provider': provider,
      'social_id': socialId,
      'email': email,
      'name': name,
      'device_name': deviceName,
    };
  }
}

/// Reset password request model
class ResetPasswordRequest {
  final String token;
  final String email;
  final String password;
  final String passwordConfirmation;

  ResetPasswordRequest({
    required this.token,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
}
