import 'dart:convert';
/// status : true
/// message : "Recipes fetched successfully"
/// data : [{"id":10,"title":"Avocado Toast","name":null,"description":"High-protein breakfast","instructions":["Toast bread","Mash avocado"],"ingredients":["2 slices bread","1 avocado"],"prep_time":"5","cook_time":"3","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"250","protein":"5.0","carbs":"20.0","fat":"10.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":"breakfast,vegan","is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-10-26T16:19:37.000000Z","updated_at":"2025-10-26T16:19:37.000000Z","user_id":"160"}]

RecipeListModel recipeListModelFromJson(String str) => RecipeListModel.fromJson(json.decode(str));
String recipeListModelToJson(RecipeListModel data) => json.encode(data.toJson());
class RecipeListModel {
  RecipeListModel({
      this.status, 
      this.message, 
      this.data,});

  RecipeListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(RecipeListData.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<RecipeListData>? data;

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

/// id : 10
/// title : "Avocado Toast"
/// name : null
/// description : "High-protein breakfast"
/// instructions : ["Toast bread","Mash avocado"]
/// ingredients : ["2 slices bread","1 avocado"]
/// prep_time : "5"
/// cook_time : "3"
/// prep_time_minutes : null
/// cook_time_minutes : null
/// servings : "1"
/// calories : "250"
/// protein : "5.0"
/// carbs : "20.0"
/// fat : "10.0"
/// protein_grams : null
/// carbs_grams : null
/// fat_grams : null
/// difficulty : "easy"
/// tags : "breakfast,vegan"
/// is_premium : true
/// image_url : "https://fitw.devdioxide.com/assets/images/default-meal.jpg"
/// created_at : "2025-10-26T16:19:37.000000Z"
/// updated_at : "2025-10-26T16:19:37.000000Z"
/// user_id : "160"

RecipeListData dataFromJson(String str) => RecipeListData.fromJson(json.decode(str));
String dataToJson(RecipeListData data) => json.encode(data.toJson());
class RecipeListData {
  RecipeListData({
      this.id, 
      this.title, 
      this.name, 
      this.description, 
      this.instructions, 
      this.ingredients, 
      this.prepTime, 
      this.cookTime, 
      this.prepTimeMinutes, 
      this.cookTimeMinutes, 
      this.servings, 
      this.calories, 
      this.protein, 
      this.carbs, 
      this.fat, 
      this.proteinGrams, 
      this.carbsGrams, 
      this.fatGrams, 
      this.difficulty, 
      this.tags, 
      this.isPremium, 
      this.imageUrl, 
      this.createdAt, 
      this.updatedAt, 
      this.userId,});

  RecipeListData.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    name = json['name'];
    description = json['description'];
    instructions = json['instructions'] != null ? json['instructions'].cast<String>() : [];
    ingredients = json['ingredients'] != null ? json['ingredients'].cast<String>() : [];
    prepTime = json['prep_time'];
    cookTime = json['cook_time'];
    prepTimeMinutes = json['prep_time_minutes'];
    cookTimeMinutes = json['cook_time_minutes'];
    servings = json['servings'];
    calories = json['calories'];
    protein = json['protein'];
    carbs = json['carbs'];
    fat = json['fat'];
    proteinGrams = json['protein_grams'];
    carbsGrams = json['carbs_grams'];
    fatGrams = json['fat_grams'];
    difficulty = json['difficulty'];
    tags = json['tags'];
    isPremium = json['is_premium'];
    imageUrl = json['image_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userId = json['user_id'];
  }
  num? id;
  String? title;
  dynamic name;
  String? description;
  List<String>? instructions;
  List<String>? ingredients;
  String? prepTime;
  String? cookTime;
  dynamic prepTimeMinutes;
  dynamic cookTimeMinutes;
  String? servings;
  String? calories;
  String? protein;
  String? carbs;
  String? fat;
  dynamic proteinGrams;
  dynamic carbsGrams;
  dynamic fatGrams;
  String? difficulty;
  String? tags;
  bool? isPremium;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;
  String? userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['name'] = name;
    map['description'] = description;
    map['instructions'] = instructions;
    map['ingredients'] = ingredients;
    map['prep_time'] = prepTime;
    map['cook_time'] = cookTime;
    map['prep_time_minutes'] = prepTimeMinutes;
    map['cook_time_minutes'] = cookTimeMinutes;
    map['servings'] = servings;
    map['calories'] = calories;
    map['protein'] = protein;
    map['carbs'] = carbs;
    map['fat'] = fat;
    map['protein_grams'] = proteinGrams;
    map['carbs_grams'] = carbsGrams;
    map['fat_grams'] = fatGrams;
    map['difficulty'] = difficulty;
    map['tags'] = tags;
    map['is_premium'] = isPremium;
    map['image_url'] = imageUrl;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['user_id'] = userId;
    return map;
  }

}