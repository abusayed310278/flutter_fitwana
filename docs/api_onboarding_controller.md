# Onboarding Controller API Documentation

## Overview
The OnboardingController handles the user onboarding process in the Fitwnata application. This includes retrieving onboarding questions, submitting user responses, generating personalized recommendations, and completing the onboarding process with subscription selection.

## Base Path
```
/api/v1/onboarding
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### OnboardingQuestion
```json
{
  "id": "username",
  "type": "text",
  "title": "Create a username",
  "required": true,
  "validation": "min:3|max:50|unique:user_profiles"
}
```

### UserProfile
```json
{
  "id": 1,
  "user_id": 8,
  "username": "fitness_enthusiast",
  "gender": "male",
  "date_of_birth": "1990-05-15",
  "health_conditions": ["none"],
  "preferred_workout_types": ["cardio", "strength"],
  "training_location": "gym",
  "fitness_goals": ["weight_loss", "muscle_gain"],
  "training_level": "intermediate",
  "weekly_training_objective": 5,
  "equipment_availability": ["dumbbells", "barbell"],
  "nutrition_knowledge_level": "intermediate",
  "preferred_recipe_type": "both",
  "weight_kg": 75.5,
  "height_cm": 180,
  "onboarding_completed": true,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### Recommendation
```json
{
  "subscription_plans": [
    {
      "id": 1,
      "name": "Basic Plan",
      "slug": "basic-plan",
      "description": "Perfect for beginners",
      "price": 9.99,
      "formatted_price": "$9.99/month",
      "interval": "month",
      "type": "basic",
      "features": [
        "Basic workout plans",
        "Limited meal plans",
        "Progress tracking",
        "Community support"
      ],
      "is_popular": false,
      "is_recommended": true,
      "recommendation_score": 8,
      "why_recommended": "Perfect for beginners to get started"
    }
  ],
  "recommended_workouts": [
    {
      "id": 1,
      "title": "Beginner Cardio",
      "description": "Perfect for starting your fitness journey",
      "level": "beginner",
      "duration": 30,
      "type": "cardio",
      "equipment": "None",
      "calories_burned": 250,
      "is_premium": false,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "recommended_meal_plans": [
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
  "onboarding_complete": false
}
```

### SubscriptionData
```json
{
  "subscription_id": 1,
  "stripe_subscription_id": "sub_123456789",
  "plan": {
    "id": 1,
    "name": "Premium Plan",
    "slug": "premium-plan",
    "price": 19.99,
    "interval": "month",
    "type": "premium",
    "is_popular": true
  },
  "status": "active",
  "type": "paid"
}
```

## API Endpoints

### 1. Get Onboarding Questions
**GET** `/onboarding/questions`

Get a list of all onboarding questions with their types, options, and validation rules.

#### Response
```json
{
  "success": true,
  "message": "Onboarding questions retrieved successfully",
  "data": [
    {
      "id": "username",
      "type": "text",
      "title": "Create a username",
      "required": true,
      "validation": "min:3|max:50|unique:user_profiles"
    },
    {
      "id": "gender",
      "type": "select",
      "title": "Gender",
      "options": ["male", "female", "other"],
      "required": true
    },
    {
      "id": "health_conditions",
      "type": "multiselect",
      "title": "Current health condition(s)",
      "options": ["diabetes", "hypertension", "heart_disease", "arthritis", "none"],
      "required": false
    }
  ]
}
```

### 2. Submit Onboarding Answers
**POST** `/onboarding/submit`

Submit user responses to the onboarding questions and create a user profile.

#### Request Body
```json
{
  "username": "fitness_enthusiast",
  "gender": "male",
  "health_conditions": ["none"],
  "preferred_workout_types": ["cardio", "strength"],
  "training_location": "gym",
  "fitness_goals": ["weight_loss", "muscle_gain"],
  "training_level": "intermediate",
  "weekly_training_objective": 5,
  "equipment_availability": ["dumbbells", "barbell"],
  "nutrition_knowledge_level": "intermediate",
  "preferred_recipe_type": "both",
  "weight_kg": 75.5,
  "height_cm": 180
}
```

#### Validation Rules
- `username`: required, string, min:3, max:50, unique in user_profiles
- `gender`: required, must be one of: male, female, other
- `health_conditions`: array
- `preferred_workout_types`: required, array, min:1
- `training_location`: required, must be one of: home, gym, outdoors, no_preference
- `fitness_goals`: required, array, min:1
- `training_level`: required, must be one of: beginner, intermediate, advanced
- `weekly_training_objective`: required, integer, min:1, max:7
- `equipment_availability`: array
- `nutrition_knowledge_level`: required, must be one of: beginner, intermediate, advanced
- `preferred_recipe_type`: required, must be one of: western, local, both
- `weight_kg`: nullable, numeric, min:30, max:300
- `height_cm`: nullable, numeric, min:100, max:250

#### Response
```json
{
  "success": true,
  "message": "Onboarding data saved successfully",
  "data": {
    "profile": {
      "id": 1,
      "user_id": 8,
      "username": "fitness_enthusiast",
      "gender": "male",
      "date_of_birth": null,
      "health_conditions": "[\"none\"]",
      "preferred_workout_types": "[\"cardio\",\"strength\"]",
      "training_location": "gym",
      "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
      "training_level": "intermediate",
      "weekly_training_objective": 5,
      "equipment_availability": "[\"dumbbells\",\"barbell\"]",
      "nutrition_knowledge_level": "intermediate",
      "preferred_recipe_type": "both",
      "weight_kg": 75.5,
      "height_cm": 180,
      "onboarding_completed": false,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "message": "Profile created successfully"
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "username": [
      "The username must be at least 3 characters."
    ],
    "training_level": [
      "The selected training level is invalid."
    ]
  }
}
```

### 3. Get Personalized Recommendations
**GET** `/onboarding/recommendations`

Get personalized recommendations based on the user's onboarding profile, including subscription plans, workouts, and meal plans.

#### Response
```json
{
  "success": true,
  "message": "Recommendations generated successfully",
  "data": {
    "subscription_plans": [
      {
        "id": 1,
        "name": "Basic Plan",
        "slug": "basic-plan",
        "description": "Perfect for beginners",
        "price": 9.99,
        "formatted_price": "$9.99/month",
        "interval": "month",
        "type": "basic",
        "features": [
          "Basic workout plans",
          "Limited meal plans",
          "Progress tracking",
          "Community support"
        ],
        "is_popular": false,
        "is_recommended": true,
        "recommendation_score": 8,
        "why_recommended": "Perfect for beginners to get started"
      }
    ],
    "recommended_workouts": [
      {
        "id": 1,
        "title": "Beginner Cardio",
        "description": "Perfect for starting your fitness journey",
        "level": "beginner",
        "duration": 30,
        "type": "cardio",
        "equipment": "None",
        "calories_burned": 250,
        "is_premium": false,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z"
      }
    ],
    "recommended_meal_plans": [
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
    "onboarding_complete": false
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Complete onboarding first"
}
```

### 4. Complete Onboarding Process
**POST** `/onboarding/complete`

Complete the onboarding process by selecting a subscription plan and providing payment information.

#### Request Body
```json
{
  "selected_plan_id": 1,
  "payment_method": "pm_123456789"
}
```

#### Validation Rules
- `selected_plan_id`: nullable, must exist in plans table
- `payment_method`: required when selected_plan_id is provided

#### Response
```json
{
  "success": true,
  "message": "Onboarding completed successfully",
  "data": {
    "onboarding_completed": true,
    "user": {
      "id": 8,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "profile": {
        "id": 1,
        "user_id": 8,
        "username": "fitness_enthusiast",
        "gender": "male",
        "date_of_birth": null,
        "health_conditions": "[\"none\"]",
        "preferred_workout_types": "[\"cardio\",\"strength\"]",
        "training_location": "gym",
        "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
        "training_level": "intermediate",
        "weekly_training_objective": 5,
        "equipment_availability": "[\"dumbbells\",\"barbell\"]",
        "nutrition_knowledge_level": "intermediate",
        "preferred_recipe_type": "both",
        "weight_kg": 75.5,
        "height_cm": 180,
        "onboarding_completed": true,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z"
      }
    },
    "subscription": {
      "subscription_id": 1,
      "stripe_subscription_id": "sub_123456789",
      "plan": {
        "id": 1,
        "name": "Premium Plan",
        "slug": "premium-plan",
        "price": 19.99,
        "interval": "month",
        "type": "premium",
        "is_popular": true
      },
      "status": "active",
      "type": "paid"
    },
    "access_level": "premium"
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "selected_plan_id": [
      "The selected plan id is invalid."
    ]
  }
}
```

#### Payment Error Response
```json
{
  "success": false,
  "message": "Payment requires additional confirmation",
  "errors": {
    "payment_intent": {
      "id": "pi_123456789",
      "client_secret": "pi_123456789_secret_abcdef"
    }
  }
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **Sequential Process**: Users must complete the questionnaire before getting recommendations
3. **Unique Username**: Usernames must be unique across the platform
4. **Profile Creation**: User profiles are created when submitting onboarding answers
5. **Recommendation Logic**: Recommendations are personalized based on user profile data
6. **Subscription Handling**: 
   - Free plans are created immediately
   - Paid plans require payment method and Stripe integration
   - Users cannot have multiple active subscriptions
7. **Onboarding Completion**: Marked by setting `onboarding_completed` flag in user profile
8. **Data Validation**: All submitted data is validated according to specified rules

## Error Responses

### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "field_name": [
      "Error message for the field"
    ]
  }
}
```

### Unauthorized Error
```json
{
  "success": false,
  "message": "Unauthorized"
}
```

### Server Error
```json
{
  "success": false,
  "message": "Failed to save onboarding data"
}
```

## Implementation Notes

1. **Question Types**: The system supports various question types:
   - `text`: For text input (e.g., username)
   - `select`: Single choice from options (e.g., gender)
   - `multiselect`: Multiple choices from options (e.g., health conditions)
   - `number`: Numeric input (e.g., weekly training objective)

2. **Data Storage**: 
   - User profile data is stored in the `user_profiles` table
   - Array data (like health conditions) is stored as JSON-encoded strings
   - The `onboarding_completed` flag tracks completion status

3. **Recommendation Algorithm**:
   - Subscription plan recommendations are scored based on user profile
   - Higher scores for plans that match user goals and experience level
   - Popular plans receive a boost in scoring
   - Workout recommendations are based on training level
   - Meal plan recommendations are currently generic but can be personalized

4. **Subscription Management**:
   - Supports both free and paid subscription plans
   - Integrates with Stripe for payment processing
   - Handles incomplete payments that require additional confirmation
   - Prevents users from having multiple active subscriptions

5. **Profile Validation**:
   - Username uniqueness is enforced at the database level
   - Enum values are validated for select fields
   - Numeric ranges are validated for weight and height
   - Array fields are validated for minimum/maximum elements

## Future Enhancements

1. **Enhanced Recommendation Engine**: 
   - Improve workout recommendations based on specific goals
   - Personalize meal plans based on dietary preferences
   - Add AI-driven recommendations

2. **Advanced Profile Validation**:
   - Add real-time username availability checking
   - Implement more sophisticated health condition validation
   - Add photo verification for profile completeness

3. **Onboarding Analytics**:
   - Track onboarding completion rates
   - Monitor drop-off points in the process
   - Collect feedback on question relevance

4. **Dynamic Question Logic**:
   - Add conditional questions based on previous answers
   - Implement skip logic for irrelevant questions
   - Add progress indicators

5. **Multi-step Onboarding**:
   - Break onboarding into multiple steps
   - Allow users to save progress and return later
   - Add tutorial content between steps

6. **Social Integration**:
   - Add option to connect with friends
   - Import fitness data from other platforms
   - Add social sharing of achievements

7. **Device Integration**:
   - Connect with fitness trackers and smartwatches
   - Import health data from mobile devices
   - Sync workout data automatically