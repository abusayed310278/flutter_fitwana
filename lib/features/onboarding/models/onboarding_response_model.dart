import 'dart:convert';
/// status : true
/// message : "Onboarding data saved successfully"

OnboardingResponseModel onboardingResponseModelFromJson(String str) => OnboardingResponseModel.fromJson(json.decode(str));
String onboardingResponseModelToJson(OnboardingResponseModel data) => json.encode(data.toJson());
class OnboardingResponseModel {
  OnboardingResponseModel({
      this.status, 
      this.message,});

  OnboardingResponseModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
  }
  bool? status;
  String? message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    return map;
  }

}