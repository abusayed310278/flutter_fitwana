import 'dart:convert';
/// status : true
/// message : "Onboarding Status"
/// onboarding : false

OnboardingStatusModel onboardingStatusModelFromJson(String str) => OnboardingStatusModel.fromJson(json.decode(str));
String onboardingStatusModelToJson(OnboardingStatusModel data) => json.encode(data.toJson());
class OnboardingStatusModel {
  OnboardingStatusModel({
      this.status, 
      this.message, 
      this.onboarding,});

  OnboardingStatusModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    onboarding = json['onboarding'];
  }
  bool? status;
  String? message;
  bool? onboarding;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    map['onboarding'] = onboarding;
    return map;
  }

}