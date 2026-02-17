# Meal Plan Controller API Documentation

## Overview
The MealPlanController handles all nutrition-related functionality in the Fitwnata application. This includes retrieving meal plans, recipes, generating weekly meal plans, and managing user favorite recipes.

## Base Path
```
/api/v1/nutrition
```

## Authentication
All endpoints require Bearer token authentication except where noted.

## Data Models

### MealPlan
```json
{
  "id": 1,
  "title": "Weight Loss Plan",
  "description": "A balanced meal plan designed for healthy weight loss",
  "duration_days": 7,
  "total_calories": 1800,
  "difficulty": "intermediate",
  "goal": "weight_loss",
  "is_premium": false,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z",
  "recipes": [
    {
      "id": 1,
      "title": "Grilled Chicken Salad",
      "description": "Healthy grilled chicken with mixed greens",
      "instructions": [
        "Grill chicken breast until fully cooked",
        "Chop mixed greens and vegetables",
        "Combine ingredients and add dressing"
      ],
      "ingredients": [
        "Chicken breast",
        "Mixed greens",
        "Cherry tomatoes",
        "Cucumber",
        "Olive oil",
        "Lemon juice"
      ],
      "prep_time": 15,
      "cook_time": 10,
      "servings": 2,
      "calories": 350,
      "protein": 35.5,
      "carbs": 12.3,
      "fat": 18.7,
      "difficulty": "easy",
      "tags": ["chicken", "salad", "low-carb"],
      "is_premium": false,
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    }
  ]
}
```

### Recipe
```json
{
  "id": 1,
  "title": "Grilled Chicken Salad",
  "description": "Healthy grilled chicken with mixed greens",
  "instructions": [
    "Grill chicken breast until fully cooked",
    "Chop mixed greens and vegetables",
    "Combine ingredients and add dressing"
  ],
  "ingredients": [
    "Chicken breast",
    "Mixed greens",
    "Cherry tomatoes",
    "Cucumber",
    "Olive oil",
    "Lemon juice"
  ],
  "prep_time": 15,
  "cook_time": 10,
  "servings": 2,
  "calories": 350,
  "protein": 35.5,
  "carbs": 12.3,
  "fat": 18.7,
  "difficulty": "easy",
  "tags": ["chicken", "salad", "low-carb"],
  "is_premium": false,
  "created_at": "2025-09-01T09:00:00.000000Z",
  "updated_at": "2025-09-01T09:00:00.000000Z"
}
```

### WeeklyPlan
```json
{
  "meal_plan": {
    "id": 1,
    "title": "Weight Loss Plan",
    "description": "A balanced meal plan designed for healthy weight loss",
    "duration_days": 7,
    "total_calories": 1800,
    "difficulty": "intermediate",
    "goal": "weight_loss",
    "is_premium": false,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z"
  },
  "weekly_schedule": {
    "day_1": {
      "breakfast": [
        {
          "id": 1,
          "title": "Oatmeal with Berries",
          "calories": 250,
          "protein": 8.2,
          "carbs": 45.1,
          "fat": 4.3,
          "pivot": {
            "meal_type": "breakfast",
            "day_of_week": 1
          }
        }
      ],
      "lunch": [
        {
          "id": 2,
          "title": "Grilled Chicken Salad",
          "calories": 350,
          "protein": 35.5,
          "carbs": 12.3,
          "fat": 18.7,
          "pivot": {
            "meal_type": "lunch",
            "day_of_week": 1
          }
        }
      ],
      "dinner": [
        {
          "id": 3,
          "title": "Baked Salmon with Vegetables",
          "calories": 420,
          "protein": 32.1,
          "carbs": 18.4,
          "fat": 25.6,
          "pivot": {
            "meal_type": "dinner",
            "day_of_week": 1
          }
        }
      ]
    }
  }
}
```

### FavoriteResponse
```json
{
  "recipe_id": 1,
  "is_favorite": true
}
```

## API Endpoints

### 1. Get All Meal Plans
**GET** `/nutrition/meal-plans`

Get a paginated list of all meal plans.

#### Response
```json
{
  "success": true,
  "message": "Meal plans retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Weight Loss Plan",
      "description": "A balanced meal plan designed for healthy weight loss",
      "duration_days": 7,
      "total_calories": 1800,
      "difficulty": "intermediate",
      "goal": "weight_loss",
      "is_premium": false,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 3,
    "per_page": 10,
    "total": 25,
    "from": 1,
    "to": 10,
    "has_more_pages": true
  }
}
```

### 2. Get Recommended Meal Plans
**GET** `/nutrition/meal-plans/recommended`

Get recommended meal plans based on user preferences.

#### Response
```json
{
  "success": true,
  "message": "Recommended meal plans retrieved",
  "data": [
    {
      "id": 1,
      "title": "Weight Loss Plan",
      "description": "A balanced meal plan designed for healthy weight loss",
      "duration_days": 7,
      "total_calories": 1800,
      "difficulty": "intermediate",
      "goal": "weight_loss",
      "is_premium": false,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ]
}
```

### 3. Get Meal Plan Details
**GET** `/nutrition/meal-plans/{meal_plan}`

Get details of a specific meal plan including associated recipes.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| meal_plan | integer | Meal plan ID |

#### Response
```json
{
  "success": true,
  "message": "Meal plan details retrieved",
  "data": {
    "id": 1,
    "title": "Weight Loss Plan",
    "description": "A balanced meal plan designed for healthy weight loss",
    "duration_days": 7,
    "total_calories": 1800,
    "difficulty": "intermediate",
    "goal": "weight_loss",
    "is_premium": false,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "recipes": [
      {
        "id": 1,
        "title": "Grilled Chicken Salad",
        "description": "Healthy grilled chicken with mixed greens",
        "instructions": [
          "Grill chicken breast until fully cooked",
          "Chop mixed greens and vegetables",
          "Combine ingredients and add dressing"
        ],
        "ingredients": [
          "Chicken breast",
          "Mixed greens",
          "Cherry tomatoes",
          "Cucumber",
          "Olive oil",
          "Lemon juice"
        ],
        "prep_time": 15,
        "cook_time": 10,
        "servings": 2,
        "calories": 350,
        "protein": 35.5,
        "carbs": 12.3,
        "fat": 18.7,
        "difficulty": "easy",
        "tags": ["chicken", "salad", "low-carb"],
        "is_premium": false,
        "created_at": "2025-09-01T09:00:00.000000Z",
        "updated_at": "2025-09-01T09:00:00.000000Z"
      }
    ]
  }
}
```

### 4. Get All Recipes
**GET** `/nutrition/recipes`

Get a paginated list of all recipes with optional filtering.

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| search | string | No | Search term to filter recipes by name |
| max_calories | integer | No | Maximum calories per serving |
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Recipes retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Grilled Chicken Salad",
      "description": "Healthy grilled chicken with mixed greens",
      "instructions": [
        "Grill chicken breast until fully cooked",
        "Chop mixed greens and vegetables",
        "Combine ingredients and add dressing"
      ],
      "ingredients": [
        "Chicken breast",
        "Mixed greens",
        "Cherry tomatoes",
        "Cucumber",
        "Olive oil",
        "Lemon juice"
      ],
      "prep_time": 15,
      "cook_time": 10,
      "servings": 2,
      "calories": 350,
      "protein": 35.5,
      "carbs": 12.3,
      "fat": 18.7,
      "difficulty": "easy",
      "tags": ["chicken", "salad", "low-carb"],
      "is_premium": false,
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 5,
    "per_page": 10,
    "total": 42,
    "from": 1,
    "to": 10,
    "has_more_pages": true
  }
}
```

### 5. Get Recipe Details
**GET** `/nutrition/recipes/{recipe}`

Get details of a specific recipe.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| recipe | integer | Recipe ID |

#### Response
```json
{
  "success": true,
  "message": "Recipe details retrieved",
  "data": {
    "id": 1,
    "title": "Grilled Chicken Salad",
    "description": "Healthy grilled chicken with mixed greens",
    "instructions": [
      "Grill chicken breast until fully cooked",
      "Chop mixed greens and vegetables",
      "Combine ingredients and add dressing"
    ],
    "ingredients": [
      "Chicken breast",
      "Mixed greens",
      "Cherry tomatoes",
      "Cucumber",
      "Olive oil",
      "Lemon juice"
    ],
    "prep_time": 15,
    "cook_time": 10,
    "servings": 2,
    "calories": 350,
    "protein": 35.5,
    "carbs": 12.3,
    "fat": 18.7,
    "difficulty": "easy",
    "tags": ["chicken", "salad", "low-carb"],
    "is_premium": false,
    "created_at": "2025-09-01T09:00:00.000000Z",
    "updated_at": "2025-09-01T09:00:00.000000Z"
  }
}
```

### 6. Get Weekly Meal Plan
**GET** `/nutrition/weekly-plan`

Get a user's weekly meal plan with recipes organized by day and meal type.

#### Response
```json
{
  "success": true,
  "message": "Weekly meal plan retrieved",
  "data": {
    "meal_plan": {
      "id": 1,
      "title": "Weight Loss Plan",
      "description": "A balanced meal plan designed for healthy weight loss",
      "duration_days": 7,
      "total_calories": 1800,
      "difficulty": "intermediate",
      "goal": "weight_loss",
      "is_premium": false,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "weekly_schedule": {
      "day_1": {
        "breakfast": [
          {
            "id": 1,
            "title": "Oatmeal with Berries",
            "calories": 250,
            "protein": 8.2,
            "carbs": 45.1,
            "fat": 4.3,
            "pivot": {
              "meal_type": "breakfast",
              "day_of_week": 1
            }
          }
        ],
        "lunch": [
          {
            "id": 2,
            "title": "Grilled Chicken Salad",
            "calories": 350,
            "protein": 35.5,
            "carbs": 12.3,
            "fat": 18.7,
            "pivot": {
              "meal_type": "lunch",
              "day_of_week": 1
            }
          }
        ],
        "dinner": [
          {
            "id": 3,
            "title": "Baked Salmon with Vegetables",
            "calories": 420,
            "protein": 32.1,
            "carbs": 18.4,
            "fat": 25.6,
            "pivot": {
              "meal_type": "dinner",
              "day_of_week": 1
            }
          }
        ]
      }
    }
  }
}
```

### 7. Toggle Recipe Favorite
**POST** `/nutrition/recipes/{recipe}/favorite`

Toggle a recipe's favorite status for the authenticated user.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| recipe | integer | Recipe ID |

#### Response
```json
{
  "success": true,
  "message": "Recipe favorite status updated",
  "data": {
    "recipe_id": 1,
    "is_favorite": true
  }
}
```

## Validation and Business Rules

1. **Meal Plan Retrieval**: All meal plans are returned with pagination (10 items per page)
2. **Recipe Filtering**: Recipes can be filtered by search term and maximum calories
3. **Recommended Meal Plans**: Currently returns up to 3 meal plans; in production, this should be filtered based on user preferences
4. **Weekly Plan Generation**: Generates a 7-day meal plan with recipes organized by day and meal type
5. **Favorite Management**: Currently returns mock data; in production, this should connect to a user favorites system
6. **User Authentication**: All endpoints require user authentication via Bearer token
7. **Relationship Loading**: Meal plan details include associated recipes through Eloquent relationships

## Error Responses

### Not Found Error
```json
{
  "success": false,
  "message": "Resource not found"
}
```

### Unauthorized Error
```json
{
  "success": false,
  "message": "Unauthorized"
}
```

### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "max_calories": [
      "The max calories must be an integer."
    ]
  }
}
```

## Implementation Notes

1. **Recipe Filtering**: The recipes endpoint supports filtering by search term (in recipe name) and maximum calories
2. **Weekly Plan Structure**: The weekly plan organizes recipes by day (1-7) and meal type (breakfast, lunch, dinner)
3. **Favorite System**: The toggle favorite functionality currently returns mock data; in production, you would implement:
   - A `user_favorite_recipes` table to track user favorites
   - Proper toggle logic to add/remove favorites
4. **Recommended Meal Plans**: Currently returns a fixed number of meal plans; in production, implement filtering based on:
   - User's preferred recipe types
   - User's dietary restrictions
   - User's nutrition goals
5. **User Meal Plans**: The weekly plan currently uses the first available meal plan; in production, implement:
   - User-specific meal plan assignment
   - Meal plan customization based on user preferences

## Future Enhancements

1. **User-Specific Recommendations**: Implement personalized meal plan recommendations based on user profiles
2. **Advanced Recipe Filtering**: Add filtering by dietary restrictions, cuisine types, and cooking time
3. **Meal Plan Customization**: Allow users to customize meal plans by swapping recipes
4. **Nutrition Tracking**: Add integration with user nutrition tracking
5. **Shopping List Generation**: Generate shopping lists based on weekly meal plans
6. **Recipe Substitution**: Suggest alternative recipes based on user preferences and dietary restrictions