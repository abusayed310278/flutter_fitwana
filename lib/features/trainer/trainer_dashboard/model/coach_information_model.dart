import 'dart:convert';
/// status : true
/// message : "Profile information retrieved successfully"
/// data : {"id":160,"name":"Ramona","email":"ahmadcoach@gmail.com","email_verified_at":null,"social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":"1","created_at":"2025-10-15T13:00:45.000000Z","updated_at":"2025-10-23T10:25:30.000000Z","last_name":"Bender","display_name":"Travis Short","whatsapp":"24","phone":null,"bio":"Omnis velit enim err","profile_photo_url":"https://fitw.devdioxide.com/assets/images/default.png","status":"approved","profile":null}

CoachInformationModel coachInformationModelFromJson(String str) => CoachInformationModel.fromJson(json.decode(str));
String coachInformationModelToJson(CoachInformationModel data) => json.encode(data.toJson());
class CoachInformationModel {
  CoachInformationModel({
      this.status, 
      this.message, 
      this.data,});

  CoachInformationModel.fromJson(dynamic json) {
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

/// id : 160
/// name : "Ramona"
/// email : "ahmadcoach@gmail.com"
/// email_verified_at : null
/// social_id : null
/// social_provider : null
/// stripe_customer_id : null
/// is_active : "1"
/// created_at : "2025-10-15T13:00:45.000000Z"
/// updated_at : "2025-10-23T10:25:30.000000Z"
/// last_name : "Bender"
/// display_name : "Travis Short"
/// whatsapp : "24"
/// phone : null
/// bio : "Omnis velit enim err"
/// profile_photo_url : "https://fitw.devdioxide.com/assets/images/default.png"
/// status : "approved"
/// profile : null

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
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

  Data.fromJson(dynamic json) {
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
  num? id;
  String? name;
  String? email;
  dynamic emailVerifiedAt;
  dynamic socialId;
  dynamic socialProvider;
  dynamic stripeCustomerId;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  String? lastName;
  String? displayName;
  String? whatsapp;
  dynamic phone;
  String? bio;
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