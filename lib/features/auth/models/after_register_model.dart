import 'dart:convert';
/// accessTokenId : "662cc3829ab45003ef84f81295157c8808704660083dc7288b9406e60879471283b1142b25cc34ef"
/// tokenType : "Bearer"
/// expiresIn : 15724800
/// accessToken : "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIwMTk5MjYxNS1hYWFlLTcxOWYtYTkyZS1lYWZjZjhiNTEwMmEiLCJqdGkiOiI2NjJjYzM4MjlhYjQ1MDAzZWY4NGY4MTI5NTE1N2M4ODA4NzA0NjYwMDgzZGM3Mjg4Yjk0MDZlNjA4Nzk0NzEyODNiMTE0MmIyNWNjMzRlZiIsImlhdCI6MTc1OTQyNTkzNS4xMzk1NTIsIm5iZiI6MTc1OTQyNTkzNS4xMzk1NTUsImV4cCI6MTc3NTE1MDczNS4xMzY5NTcsInN1YiI6IjczIiwic2NvcGVzIjpbXX0.mnpK1v0F-NiyWHAieetjas5lx7S4YEwF7ckeVb57hP7gJBC7YbLCUQ5Q-d635Nx4xsTyB6lJE9o_nnFB2lS09-EoaiRFl8_UkZ_kxmprg81RMbuHaeGMce5cvOZiGbgN3nNwPZAfmrlXegBzmaM36eSu61Gp0_d2NS-X2887S3aVV425SMf6m78TNgSQJZ6sDdspCdayWRHcoAFXaAyTg08s_KB1BaWK9stysLM3WrnpWbMqV8KX8y-mqZKFIGd-IVRd9IWyeNYZHG-qjou1gXEZPG6GpfjM7r-mURK0ZygZTakosHHtiNAXUXfP9663f9rkpeyZMV8bBw-SUPO7ZxAmJCZVicBuEYKRCAtu7YpF6_Xi7IaHuizBUIMnNNQ6EvYxdNnuxyOpDf7rtbHfkI451pNcFL81ymo8uOIXJtmYZ2HAbbyim_ElI30xZ9o8kH1y-alYozpbyu_znvomgJIcFryC2YoYvauU2mFkwq6hu_DdL0Gl7Kfz3q_curfGeoMI1Mocr_Ip1bjd-THW4N9DUhUq2pSY7twSKb6p0pVwfOfnlnqRqWlS0hEBVWo2WrdevO_hoXrFJSF0ENwE6JcUyChZbJ_Y1ooFAcipYIDEO3jx2S6IXxA7kcRZeqatnGiO9ykuPfAxMZNvREFvo4ISFeZZVpva3cvfhkXQU7w"

AfterRegisterModel afterRegisterModelFromJson(String str) => AfterRegisterModel.fromJson(json.decode(str));
String afterRegisterModelToJson(AfterRegisterModel data) => json.encode(data.toJson());
class AfterRegisterModel {
  AfterRegisterModel({
      this.accessTokenId, 
      this.tokenType, 
      this.expiresIn, 
      this.accessToken,});

  AfterRegisterModel.fromJson(dynamic json) {
    accessTokenId = json['accessTokenId'];
    tokenType = json['tokenType'];
    expiresIn = json['expiresIn'];
    accessToken = json['accessToken'];
  }
  String? accessTokenId;
  String? tokenType;
  num? expiresIn;
  String? accessToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['accessTokenId'] = accessTokenId;
    map['tokenType'] = tokenType;
    map['expiresIn'] = expiresIn;
    map['accessToken'] = accessToken;
    return map;
  }

}