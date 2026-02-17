import 'dart:convert';
/// status : true
/// message : "Meal plans fetched successfully"
/// data : [{"id":13,"title":"7-Day Fat Loss Plan","name":null,"description":"7-day calorie-controlled plan","duration_days":"7","total_calories":"1800","difficulty":"medium","goal":"weight_loss","is_premium":"1","image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-02T14:20:00.000000Z","updated_at":"2025-11-02T14:20:00.000000Z","user_id":"162","meal_recipes":[{"meal_plan_id":"13","recipe_id":"12","day_of_week":"1","meal_type":"breakfast","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}},{"meal_plan_id":"13","recipe_id":"12","day_of_week":"1","meal_type":"lunch","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}}]},{"id":12,"title":"7-Day Fat Loss Plan","name":null,"description":"7-day calorie-controlled plan","duration_days":"7","total_calories":"1800","difficulty":"medium","goal":"weight_loss","is_premium":"1","image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-02T14:19:51.000000Z","updated_at":"2025-11-02T14:19:51.000000Z","user_id":"162","meal_recipes":[{"meal_plan_id":"12","recipe_id":"12","day_of_week":"1","meal_type":"breakfast","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}},{"meal_plan_id":"12","recipe_id":"12","day_of_week":"1","meal_type":"lunch","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}}]}]

MealPlanListModel mealPlanListModelFromJson(String str) => MealPlanListModel.fromJson(json.decode(str));
String mealPlanListModelToJson(MealPlanListModel data) => json.encode(data.toJson());
class MealPlanListModel {
  MealPlanListModel({
      this.status, 
      this.message, 
      this.data,});

  MealPlanListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(MealPlanListData.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<MealPlanListData>? data;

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

/// id : 13
/// title : "7-Day Fat Loss Plan"
/// name : null
/// description : "7-day calorie-controlled plan"
/// duration_days : "7"
/// total_calories : "1800"
/// difficulty : "medium"
/// goal : "weight_loss"
/// is_premium : "1"
/// image_url : "https://fitw.devdioxide.com/assets/images/default-meal.jpg"
/// created_at : "2025-11-02T14:20:00.000000Z"
/// updated_at : "2025-11-02T14:20:00.000000Z"
/// user_id : "162"
/// meal_recipes : [{"meal_plan_id":"13","recipe_id":"12","day_of_week":"1","meal_type":"breakfast","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}},{"meal_plan_id":"13","recipe_id":"12","day_of_week":"1","meal_type":"lunch","recipe":{"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}}]

MealPlanListData dataFromJson(String str) => MealPlanListData.fromJson(json.decode(str));
String dataToJson(MealPlanListData data) => json.encode(data.toJson());
class MealPlanListData {
  MealPlanListData({
      this.id, 
      this.title, 
      this.name, 
      this.description, 
      this.durationDays, 
      this.totalCalories, 
      this.difficulty, 
      this.goal, 
      this.isPremium, 
      this.imageUrl, 
      this.createdAt, 
      this.updatedAt, 
      this.userId, 
      this.mealRecipes,});

  MealPlanListData.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    name = json['name'];
    description = json['description'];
    durationDays = json['duration_days'];
    totalCalories = json['total_calories'];
    difficulty = json['difficulty'];
    goal = json['goal'];
    isPremium = json['is_premium'];
    imageUrl = json['image_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userId = json['user_id'];
    if (json['meal_recipes'] != null) {
      mealRecipes = [];
      json['meal_recipes'].forEach((v) {
        mealRecipes?.add(MealRecipes.fromJson(v));
      });
    }
  }
  num? id;
  String? title;
  dynamic name;
  String? description;
  String? durationDays;
  String? totalCalories;
  String? difficulty;
  String? goal;
  String? isPremium;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;
  String? userId;
  List<MealRecipes>? mealRecipes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['name'] = name;
    map['description'] = description;
    map['duration_days'] = durationDays;
    map['total_calories'] = totalCalories;
    map['difficulty'] = difficulty;
    map['goal'] = goal;
    map['is_premium'] = isPremium;
    map['image_url'] = imageUrl;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['user_id'] = userId;
    if (mealRecipes != null) {
      map['meal_recipes'] = mealRecipes?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// meal_plan_id : "13"
/// recipe_id : "12"
/// day_of_week : "1"
/// meal_type : "breakfast"
/// recipe : {"id":12,"title":"Fusion mix","name":null,"description":"tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this","instructions":["fiest add sugar, then add book, then add 2 tb of salt"],"ingredients":["food, smith, elantro, sugar, salt lake"],"prep_time":"10","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"50","protein":"20.0","carbs":null,"fat":null,"protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":null,"is_premium":true,"image_url":"https://fitw.devdioxide.com/assets/images/default-meal.jpg","created_at":"2025-11-01T13:19:16.000000Z","updated_at":"2025-11-01T13:26:41.000000Z","user_id":"165"}

MealRecipes mealRecipesFromJson(String str) => MealRecipes.fromJson(json.decode(str));
String mealRecipesToJson(MealRecipes data) => json.encode(data.toJson());
class MealRecipes {
  MealRecipes({
      this.mealPlanId, 
      this.recipeId, 
      this.dayOfWeek, 
      this.mealType, 
      this.recipe,});

  MealRecipes.fromJson(dynamic json) {
    mealPlanId = json['meal_plan_id'];
    recipeId = json['recipe_id'];
    dayOfWeek = json['day_of_week'];
    mealType = json['meal_type'];
    recipe = json['recipe'] != null ? Recipe.fromJson(json['recipe']) : null;
  }
  String? mealPlanId;
  String? recipeId;
  String? dayOfWeek;
  String? mealType;
  Recipe? recipe;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['meal_plan_id'] = mealPlanId;
    map['recipe_id'] = recipeId;
    map['day_of_week'] = dayOfWeek;
    map['meal_type'] = mealType;
    if (recipe != null) {
      map['recipe'] = recipe?.toJson();
    }
    return map;
  }

}

/// id : 12
/// title : "Fusion mix"
/// name : null
/// description : "tets me to do it so we can you plz send me a picture wale lyrics meaning guardian of this"
/// instructions : ["fiest add sugar, then add book, then add 2 tb of salt"]
/// ingredients : ["food, smith, elantro, sugar, salt lake"]
/// prep_time : "10"
/// cook_time : "15"
/// prep_time_minutes : null
/// cook_time_minutes : null
/// servings : "1"
/// calories : "50"
/// protein : "20.0"
/// carbs : null
/// fat : null
/// protein_grams : null
/// carbs_grams : null
/// fat_grams : null
/// difficulty : "easy"
/// tags : null
/// is_premium : true
/// image_url : "https://fitw.devdioxide.com/assets/images/default-meal.jpg"
/// created_at : "2025-11-01T13:19:16.000000Z"
/// updated_at : "2025-11-01T13:26:41.000000Z"
/// user_id : "165"

Recipe recipeFromJson(String str) => Recipe.fromJson(json.decode(str));
String recipeToJson(Recipe data) => json.encode(data.toJson());
class Recipe {
  Recipe({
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

  Recipe.fromJson(dynamic json) {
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
  dynamic carbs;
  dynamic fat;
  dynamic proteinGrams;
  dynamic carbsGrams;
  dynamic fatGrams;
  String? difficulty;
  dynamic tags;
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