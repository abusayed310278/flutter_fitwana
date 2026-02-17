import 'dart:convert';
/// message : "Meal plans retrieved successfully"
/// data : [{"id":1,"title":"7-Day Beginner Healthy Eating","name":null,"description":"A simple and nutritious meal plan perfect for those starting their healthy eating journey.","duration_days":"7","total_calories":"1800","difficulty":"easy","goal":"general_health","is_premium":"0","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:43.000000Z","meal_recipes":[{"meal_plan_id":"1","recipe_id":"1","day_of_week":"1","meal_type":"breakfast","recipe":{"id":1,"title":"Protein Power Smoothie","name":null,"description":"A delicious high-protein smoothie perfect for post-workout recovery.","instructions":["Add all ingredients to a blender","Blend until smooth and creamy","Add ice cubes for desired consistency","Pour into glass and enjoy immediately"],"ingredients":["1 scoop vanilla protein powder","1 banana","1 cup unsweetened almond milk","1 tbsp almond butter","1 tsp honey","Ice cubes"],"prep_time":"5","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"280","protein":"25.0","carbs":"30.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["protein","smoothie","post-workout","quick"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"1","recipe_id":"2","day_of_week":"1","meal_type":"lunch","recipe":{"id":2,"title":"Quinoa Buddha Bowl","name":null,"description":"Nutritious and colorful bowl packed with quinoa, vegetables, and tahini dressing.","instructions":["Cook quinoa according to package instructions","Prepare all vegetables and set aside","Mix tahini with lemon juice, salt, and pepper for dressing","Assemble bowl with quinoa as base","Top with vegetables and chickpeas","Drizzle with tahini dressing"],"ingredients":["1 cup quinoa","2 cups mixed greens","1 avocado, sliced","1 cup roasted chickpeas","1 bell pepper, sliced","1 cucumber, diced","2 tbsp tahini","1 lemon, juiced","Salt and pepper to taste"],"prep_time":"20","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"420","protein":"15.0","carbs":"58.0","fat":"16.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["vegan","healthy","quinoa","bowl","lunch"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"1","recipe_id":"4","day_of_week":"1","meal_type":"dinner","recipe":{"id":4,"title":"Overnight Chia Pudding","name":null,"description":"Make-ahead breakfast loaded with omega-3s and fiber.","instructions":["Mix chia seeds, coconut milk, maple syrup, and vanilla","Stir well to prevent clumping","Refrigerate overnight or at least 4 hours","Stir before serving","Top with fresh berries and nuts"],"ingredients":["1/4 cup chia seeds","1 cup coconut milk","2 tbsp maple syrup","1 tsp vanilla extract","Fresh berries for topping","Chopped nuts for topping"],"prep_time":"10","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"220","protein":"8.0","carbs":"25.0","fat":"12.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["chia","breakfast","make-ahead","healthy","vegan"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}}]},{"id":4,"title":"Plant-Based Power","name":null,"description":"Complete vegan meal plan providing all essential nutrients for optimal health.","duration_days":"10","total_calories":"1900","difficulty":"medium","goal":"general_health","is_premium":"0","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:43.000000Z","meal_recipes":[{"meal_plan_id":"4","recipe_id":"2","day_of_week":"1","meal_type":"breakfast","recipe":{"id":2,"title":"Quinoa Buddha Bowl","name":null,"description":"Nutritious and colorful bowl packed with quinoa, vegetables, and tahini dressing.","instructions":["Cook quinoa according to package instructions","Prepare all vegetables and set aside","Mix tahini with lemon juice, salt, and pepper for dressing","Assemble bowl with quinoa as base","Top with vegetables and chickpeas","Drizzle with tahini dressing"],"ingredients":["1 cup quinoa","2 cups mixed greens","1 avocado, sliced","1 cup roasted chickpeas","1 bell pepper, sliced","1 cucumber, diced","2 tbsp tahini","1 lemon, juiced","Salt and pepper to taste"],"prep_time":"20","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"420","protein":"15.0","carbs":"58.0","fat":"16.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["vegan","healthy","quinoa","bowl","lunch"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"4","recipe_id":"4","day_of_week":"1","meal_type":"snack","recipe":{"id":4,"title":"Overnight Chia Pudding","name":null,"description":"Make-ahead breakfast loaded with omega-3s and fiber.","instructions":["Mix chia seeds, coconut milk, maple syrup, and vanilla","Stir well to prevent clumping","Refrigerate overnight or at least 4 hours","Stir before serving","Top with fresh berries and nuts"],"ingredients":["1/4 cup chia seeds","1 cup coconut milk","2 tbsp maple syrup","1 tsp vanilla extract","Fresh berries for topping","Chopped nuts for topping"],"prep_time":"10","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"220","protein":"8.0","carbs":"25.0","fat":"12.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["chia","breakfast","make-ahead","healthy","vegan"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"4","recipe_id":"6","day_of_week":"1","meal_type":"lunch","recipe":{"id":6,"title":"Green Detox Smoothie","name":null,"description":"Nutrient-packed green smoothie to boost energy and support detoxification.","instructions":["Add all ingredients to blender","Blend until completely smooth","Add ice for desired consistency","Strain if preferred","Serve immediately"],"ingredients":["2 cups fresh spinach","1 green apple, cored","1/2 avocado","1 cucumber","1 lemon, juiced","1 inch fresh ginger","1 cup coconut water","Ice cubes"],"prep_time":"5","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"180","protein":"4.0","carbs":"38.0","fat":"3.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["green","detox","smoothie","healthy","vegan"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"4","recipe_id":"7","day_of_week":"1","meal_type":"dinner","recipe":{"id":7,"title":"Stuffed Sweet Potato","name":null,"description":"Roasted sweet potato stuffed with black beans, quinoa, and fresh vegetables.","instructions":["Bake sweet potatoes at 400°F for 45 minutes","Sauté onion and bell pepper in olive oil","Mix quinoa with black beans and sautéed vegetables","Cut open baked sweet potatoes","Stuff with quinoa mixture","Top with avocado and cilantro","Drizzle with lime juice"],"ingredients":["4 large sweet potatoes","1 cup cooked quinoa","1 can black beans, drained","1 bell pepper, diced","1/2 red onion, diced","1 avocado, diced","2 tbsp olive oil","Lime juice","Cilantro for garnish"],"prep_time":"10","cook_time":"45","prep_time_minutes":null,"cook_time_minutes":null,"servings":"4","calories":"320","protein":"12.0","carbs":"58.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["sweet-potato","stuffed","vegan","dinner","healthy"],"is_premium":true,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}}]},{"id":5,"title":"Quick & Easy Meals","name":null,"description":"Fast and simple meal plan for busy lifestyles without compromising nutrition.","duration_days":"5","total_calories":"1700","difficulty":"easy","goal":"convenience","is_premium":"0","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:43.000000Z","meal_recipes":[{"meal_plan_id":"5","recipe_id":"1","day_of_week":"1","meal_type":"dinner","recipe":{"id":1,"title":"Protein Power Smoothie","name":null,"description":"A delicious high-protein smoothie perfect for post-workout recovery.","instructions":["Add all ingredients to a blender","Blend until smooth and creamy","Add ice cubes for desired consistency","Pour into glass and enjoy immediately"],"ingredients":["1 scoop vanilla protein powder","1 banana","1 cup unsweetened almond milk","1 tbsp almond butter","1 tsp honey","Ice cubes"],"prep_time":"5","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"280","protein":"25.0","carbs":"30.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["protein","smoothie","post-workout","quick"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"5","recipe_id":"5","day_of_week":"1","meal_type":"breakfast","recipe":{"id":5,"title":"Mediterranean Chicken Wrap","name":null,"description":"Fresh and flavorful wrap with Mediterranean-inspired ingredients.","instructions":["Warm tortillas slightly","Spread hummus evenly on each tortilla","Layer chicken, cucumber, tomatoes, and onion","Sprinkle with feta cheese and herbs","Drizzle with olive oil","Roll tightly and slice in half"],"ingredients":["2 large whole wheat tortillas","2 cups cooked chicken breast, sliced","1/2 cup hummus","1 cucumber, diced","2 tomatoes, diced","1/4 red onion, thinly sliced","1/4 cup feta cheese","2 tbsp olive oil","Fresh herbs (parsley, mint)"],"prep_time":"15","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"350","protein":"28.0","carbs":"32.0","fat":"14.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["mediterranean","wrap","chicken","lunch","quick"],"is_premium":true,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"5","recipe_id":"8","day_of_week":"1","meal_type":"lunch","recipe":{"id":8,"title":"Energy Balls","name":null,"description":"No-bake energy balls perfect for a quick snack or pre-workout fuel.","instructions":["Mix all ingredients in a large bowl","Stir until well combined","Refrigerate for 30 minutes","Roll mixture into 12 balls","Store in refrigerator up to 1 week"],"ingredients":["1 cup rolled oats","1/2 cup peanut butter","1/3 cup honey","1/3 cup mini chocolate chips","1/3 cup ground flaxseed","1 tsp vanilla extract","Pinch of salt"],"prep_time":"15","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"12","calories":"85","protein":"3.0","carbs":"12.0","fat":"4.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["energy-balls","snack","no-bake","healthy","pre-workout"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}}]},{"id":8,"title":"Family-Friendly Nutrition","name":null,"description":"Nutritious and delicious meals that the whole family will enjoy.","duration_days":"14","total_calories":"1850","difficulty":"easy","goal":"family","is_premium":"0","image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:43.000000Z","meal_recipes":[{"meal_plan_id":"8","recipe_id":"3","day_of_week":"1","meal_type":"lunch","recipe":{"id":3,"title":"Grilled Salmon with Vegetables","name":null,"description":"Perfectly grilled salmon with a medley of roasted seasonal vegetables.","instructions":["Preheat grill to medium-high heat","Season salmon with salt, pepper, and paprika","Toss vegetables with olive oil and garlic powder","Grill salmon for 4-5 minutes per side","Roast vegetables in oven at 400°F for 20 minutes","Serve salmon with roasted vegetables","Garnish with fresh herbs"],"ingredients":["4 salmon fillets (6 oz each)","2 zucchini, sliced","1 bell pepper, chopped","1 red onion, sliced","2 tbsp olive oil","2 tsp garlic powder","1 tsp paprika","Salt and pepper to taste","Fresh herbs for garnish"],"prep_time":"15","cook_time":"25","prep_time_minutes":null,"cook_time_minutes":null,"servings":"4","calories":"380","protein":"35.0","carbs":"12.0","fat":"22.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["salmon","grilled","vegetables","dinner","high-protein"],"is_premium":true,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"8","recipe_id":"7","day_of_week":"1","meal_type":"breakfast","recipe":{"id":7,"title":"Stuffed Sweet Potato","name":null,"description":"Roasted sweet potato stuffed with black beans, quinoa, and fresh vegetables.","instructions":["Bake sweet potatoes at 400°F for 45 minutes","Sauté onion and bell pepper in olive oil","Mix quinoa with black beans and sautéed vegetables","Cut open baked sweet potatoes","Stuff with quinoa mixture","Top with avocado and cilantro","Drizzle with lime juice"],"ingredients":["4 large sweet potatoes","1 cup cooked quinoa","1 can black beans, drained","1 bell pepper, diced","1/2 red onion, diced","1 avocado, diced","2 tbsp olive oil","Lime juice","Cilantro for garnish"],"prep_time":"10","cook_time":"45","prep_time_minutes":null,"cook_time_minutes":null,"servings":"4","calories":"320","protein":"12.0","carbs":"58.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["sweet-potato","stuffed","vegan","dinner","healthy"],"is_premium":true,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"8","recipe_id":"8","day_of_week":"1","meal_type":"dinner","recipe":{"id":8,"title":"Energy Balls","name":null,"description":"No-bake energy balls perfect for a quick snack or pre-workout fuel.","instructions":["Mix all ingredients in a large bowl","Stir until well combined","Refrigerate for 30 minutes","Roll mixture into 12 balls","Store in refrigerator up to 1 week"],"ingredients":["1 cup rolled oats","1/2 cup peanut butter","1/3 cup honey","1/3 cup mini chocolate chips","1/3 cup ground flaxseed","1 tsp vanilla extract","Pinch of salt"],"prep_time":"15","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"12","calories":"85","protein":"3.0","carbs":"12.0","fat":"4.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["energy-balls","snack","no-bake","healthy","pre-workout"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}}]}]
/// pagination : {"total":4,"per_page":10,"current_page":1,"last_page":1,"from":1,"to":4}

MealPlanModel mealPlanModelFromJson(String str) => MealPlanModel.fromJson(json.decode(str));
String mealPlanModelToJson(MealPlanModel data) => json.encode(data.toJson());
class MealPlanModel {
  MealPlanModel({
      this.message, 
      this.data, 
      this.pagination,});

  MealPlanModel.fromJson(dynamic json) {
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(MealPlanData.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  String? message;
  List<MealPlanData>? data;
  Pagination? pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      map['pagination'] = pagination?.toJson();
    }
    return map;
  }

}

/// total : 4
/// per_page : 10
/// current_page : 1
/// last_page : 1
/// from : 1
/// to : 4

Pagination paginationFromJson(String str) => Pagination.fromJson(json.decode(str));
String paginationToJson(Pagination data) => json.encode(data.toJson());
class Pagination {
  Pagination({
      this.total, 
      this.perPage, 
      this.currentPage, 
      this.lastPage, 
      this.from, 
      this.to,});

  Pagination.fromJson(dynamic json) {
    total = json['total'];
    perPage = json['per_page'];
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    from = json['from'];
    to = json['to'];
  }
  num? total;
  num? perPage;
  num? currentPage;
  num? lastPage;
  num? from;
  num? to;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = total;
    map['per_page'] = perPage;
    map['current_page'] = currentPage;
    map['last_page'] = lastPage;
    map['from'] = from;
    map['to'] = to;
    return map;
  }

}

/// id : 1
/// title : "7-Day Beginner Healthy Eating"
/// name : null
/// description : "A simple and nutritious meal plan perfect for those starting their healthy eating journey."
/// duration_days : "7"
/// total_calories : "1800"
/// difficulty : "easy"
/// goal : "general_health"
/// is_premium : "0"
/// image_url : "https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80"
/// created_at : "2025-09-07T06:49:14.000000Z"
/// updated_at : "2025-09-07T07:05:43.000000Z"
/// meal_recipes : [{"meal_plan_id":"1","recipe_id":"1","day_of_week":"1","meal_type":"breakfast","recipe":{"id":1,"title":"Protein Power Smoothie","name":null,"description":"A delicious high-protein smoothie perfect for post-workout recovery.","instructions":["Add all ingredients to a blender","Blend until smooth and creamy","Add ice cubes for desired consistency","Pour into glass and enjoy immediately"],"ingredients":["1 scoop vanilla protein powder","1 banana","1 cup unsweetened almond milk","1 tbsp almond butter","1 tsp honey","Ice cubes"],"prep_time":"5","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"280","protein":"25.0","carbs":"30.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["protein","smoothie","post-workout","quick"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"1","recipe_id":"2","day_of_week":"1","meal_type":"lunch","recipe":{"id":2,"title":"Quinoa Buddha Bowl","name":null,"description":"Nutritious and colorful bowl packed with quinoa, vegetables, and tahini dressing.","instructions":["Cook quinoa according to package instructions","Prepare all vegetables and set aside","Mix tahini with lemon juice, salt, and pepper for dressing","Assemble bowl with quinoa as base","Top with vegetables and chickpeas","Drizzle with tahini dressing"],"ingredients":["1 cup quinoa","2 cups mixed greens","1 avocado, sliced","1 cup roasted chickpeas","1 bell pepper, sliced","1 cucumber, diced","2 tbsp tahini","1 lemon, juiced","Salt and pepper to taste"],"prep_time":"20","cook_time":"15","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"420","protein":"15.0","carbs":"58.0","fat":"16.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"medium","tags":["vegan","healthy","quinoa","bowl","lunch"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}},{"meal_plan_id":"1","recipe_id":"4","day_of_week":"1","meal_type":"dinner","recipe":{"id":4,"title":"Overnight Chia Pudding","name":null,"description":"Make-ahead breakfast loaded with omega-3s and fiber.","instructions":["Mix chia seeds, coconut milk, maple syrup, and vanilla","Stir well to prevent clumping","Refrigerate overnight or at least 4 hours","Stir before serving","Top with fresh berries and nuts"],"ingredients":["1/4 cup chia seeds","1 cup coconut milk","2 tbsp maple syrup","1 tsp vanilla extract","Fresh berries for topping","Chopped nuts for topping"],"prep_time":"10","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"2","calories":"220","protein":"8.0","carbs":"25.0","fat":"12.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["chia","breakfast","make-ahead","healthy","vegan"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}}]

MealPlanData dataFromJson(String str) => MealPlanData.fromJson(json.decode(str));
String dataToJson(MealPlanData data) => json.encode(data.toJson());
class MealPlanData {
  MealPlanData({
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
      this.mealRecipes,});

  MealPlanData.fromJson(dynamic json) {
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
    if (mealRecipes != null) {
      map['meal_recipes'] = mealRecipes?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// meal_plan_id : "1"
/// recipe_id : "1"
/// day_of_week : "1"
/// meal_type : "breakfast"
/// recipe : {"id":1,"title":"Protein Power Smoothie","name":null,"description":"A delicious high-protein smoothie perfect for post-workout recovery.","instructions":["Add all ingredients to a blender","Blend until smooth and creamy","Add ice cubes for desired consistency","Pour into glass and enjoy immediately"],"ingredients":["1 scoop vanilla protein powder","1 banana","1 cup unsweetened almond milk","1 tbsp almond butter","1 tsp honey","Ice cubes"],"prep_time":"5","cook_time":"0","prep_time_minutes":null,"cook_time_minutes":null,"servings":"1","calories":"280","protein":"25.0","carbs":"30.0","fat":"8.0","protein_grams":null,"carbs_grams":null,"fat_grams":null,"difficulty":"easy","tags":["protein","smoothie","post-workout","quick"],"is_premium":false,"image_url":"https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80","created_at":"2025-09-07T06:49:14.000000Z","updated_at":"2025-09-07T07:05:25.000000Z"}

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

/// id : 1
/// title : "Protein Power Smoothie"
/// name : null
/// description : "A delicious high-protein smoothie perfect for post-workout recovery."
/// instructions : ["Add all ingredients to a blender","Blend until smooth and creamy","Add ice cubes for desired consistency","Pour into glass and enjoy immediately"]
/// ingredients : ["1 scoop vanilla protein powder","1 banana","1 cup unsweetened almond milk","1 tbsp almond butter","1 tsp honey","Ice cubes"]
/// prep_time : "5"
/// cook_time : "0"
/// prep_time_minutes : null
/// cook_time_minutes : null
/// servings : "1"
/// calories : "280"
/// protein : "25.0"
/// carbs : "30.0"
/// fat : "8.0"
/// protein_grams : null
/// carbs_grams : null
/// fat_grams : null
/// difficulty : "easy"
/// tags : ["protein","smoothie","post-workout","quick"]
/// is_premium : false
/// image_url : "https://images.unsplash.com/photo-1534835870752-96a875c7caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80"
/// created_at : "2025-09-07T06:49:14.000000Z"
/// updated_at : "2025-09-07T07:05:25.000000Z"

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
      this.updatedAt,});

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
    tags = json['tags'] != null ? json['tags'] : [];
    isPremium = json['is_premium'];
    imageUrl = json['image_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
  dynamic tags;
  bool? isPremium;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;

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
    return map;
  }

}