# User Profile Controller API Documentation

## Overview
The UserProfileController handles all user profile functionality in the Fitwnata application. This includes retrieving user profile information, updating profile details, and uploading user avatars.

## Base Path
```
/api/v1
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### User
```json
{
  "id": 8,
  "name": "John Doe",
  "email": "john.doe@example.com",
  "created_at": "2025-09-01T10:00:00.000000Z"
}
```

### UserProfile
```json
{
  "id": 1,
  "user_id": 8,
  "username": "johndoe",
  "gender": "male",
  "weight_kg": 75.5,
  "height_cm": 180,
  "date_of_birth": "1990-05-15",
  "health_conditions": "[\"none\"]",
  "preferred_workout_types": "[\"cardio\",\"strength\"]",
  "training_location": "gym",
  "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
  "training_level": "intermediate",
  "weekly_training_objective": 5,
  "equipment_availability": "[\"dumbbells\",\"barbell\"]",
  "nutrition_knowledge_level": "intermediate",
  "preferred_recipe_type": "both",
  "onboarding_completed": true,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### ProfileResponse
```json
{
  "user": {
    "id": 8,
    "name": "John Doe",
    "email": "john.doe@example.com",
    "created_at": "2025-09-01T10:00:00.000000Z"
  },
  "profile": {
    "id": 1,
    "user_id": 8,
    "username": "johndoe",
    "gender": "male",
    "weight_kg": 75.5,
    "height_cm": 180,
    "date_of_birth": "1990-05-15",
    "health_conditions": "[\"none\"]",
    "preferred_workout_types": "[\"cardio\",\"strength\"]",
    "training_location": "gym",
    "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
    "training_level": "intermediate",
    "weekly_training_objective": 5,
    "equipment_availability": "[\"dumbbells\",\"barbell\"]",
    "nutrition_knowledge_level": "intermediate",
    "preferred_recipe_type": "both",
    "onboarding_completed": true,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z"
  }
}
```

### AvatarResponse
```json
{
  "avatar_url": "avatars/abc123.jpg"
}
```

## API Endpoints

### 1. Get User Profile
**GET** `/profile`

Get the authenticated user's profile information including both user and profile details.

#### Response
```json
{
  "success": true,
  "message": "Success",
  "data": {
    "user": {
      "id": 8,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "profile": {
      "id": 1,
      "user_id": 8,
      "username": "johndoe",
      "gender": "male",
      "weight_kg": 75.5,
      "height_cm": 180,
      "date_of_birth": "1990-05-15",
      "health_conditions": "[\"none\"]",
      "preferred_workout_types": "[\"cardio\",\"strength\"]",
      "training_location": "gym",
      "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
      "training_level": "intermediate",
      "weekly_training_objective": 5,
      "equipment_availability": "[\"dumbbells\",\"barbell\"]",
      "nutrition_knowledge_level": "intermediate",
      "preferred_recipe_type": "both",
      "onboarding_completed": true,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  }
}
```

### 2. Update User Profile
**POST** `/profile`

Update the authenticated user's profile information. Supports partial updates - only provided fields will be updated.

#### Request Body
```json
{
  "name": "John Smith",
  "username": "johnsmith",
  "gender": "male",
  "weight_kg": 74.2,
  "height_cm": 180
}
```

#### Validation Rules
- `name`: sometimes, string, max:255
- `username`: sometimes, string, min:3, max:50
- `gender`: sometimes, must be one of: male, female, other
- `weight_kg`: sometimes, numeric, min:30, max:300
- `height_cm`: sometimes, numeric, min:100, max:250

#### Response
```json
{
  "success": true,
  "message": "Profile updated successfully",
  "data": {
    "user": {
      "id": 8,
      "name": "John Smith",
      "email": "john.doe@example.com",
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "profile": {
      "id": 1,
      "user_id": 8,
      "username": "johnsmith",
      "gender": "male",
      "weight_kg": 74.2,
      "height_cm": 180,
      "date_of_birth": "1990-05-15",
      "health_conditions": "[\"none\"]",
      "preferred_workout_types": "[\"cardio\",\"strength\"]",
      "training_location": "gym",
      "fitness_goals": "[\"weight_loss\",\"muscle_gain\"]",
      "training_level": "intermediate",
      "weekly_training_objective": 5,
      "equipment_availability": "[\"dumbbells\",\"barbell\"]",
      "nutrition_knowledge_level": "intermediate",
      "preferred_recipe_type": "both",
      "onboarding_completed": true,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T11:00:00.000000Z"
    }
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
    "weight_kg": [
      "The weight kg must be at least 30."
    ]
  }
}
```

### 3. Upload Avatar
**POST** `/profile/avatar`

Upload a new avatar image for the authenticated user.

#### Request Body
Form data with avatar file:
```
avatar: [image file]
```

#### Validation Rules
- `avatar`: required, image file, must be jpeg, png, or jpg, max size 2MB

#### Response
```json
{
  "success": true,
  "message": "Avatar uploaded successfully",
  "data": {
    "avatar_url": "avatars/abc123.jpg"
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "avatar": [
      "The avatar must be an image."
    ]
  }
}
```

#### No File Error Response
```json
{
  "success": false,
  "message": "No file uploaded"
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **User Ownership**: Users can only access and modify their own profile information
3. **Partial Updates**: The update endpoint supports partial updates - only provided fields are updated
4. **Username Uniqueness**: Usernames must be unique across the platform
5. **Data Validation**: All submitted data is validated according to specified rules
6. **File Validation**: Avatar uploads must be valid image files with appropriate size limits
7. **Profile Creation**: User profiles are created during the onboarding process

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
  "message": "Failed to update profile"
}
```

## Implementation Notes

1. **Profile Relationship**: User profiles are stored in a separate `user_profiles` table linked to the `users` table
2. **Partial Updates**: The update method uses Laravel's `sometimes` validation rule to allow partial updates
3. **File Storage**: Avatar images are stored in the `avatars` directory in the public storage disk
4. **Response Consistency**: All responses use the standardized format provided by BaseApiController
5. **Data Loading**: The show method eager loads the user profile to prevent N+1 query issues
6. **Field Updates**: The update method separately updates user and profile information based on provided fields

## Future Enhancements

1. **Enhanced Profile Fields**: Add more profile customization options
2. **Avatar Processing**: Add image processing for consistent sizing and formats
3. **Profile Privacy**: Add privacy settings for profile visibility
4. **Social Integration**: Add social media profile linking
5. **Profile Verification**: Add profile verification features
6. **Advanced Validation**: Add more sophisticated validation rules for profile data
7. **Profile Analytics**: Add profile view tracking and analytics
8. **Bulk Profile Updates**: Add support for updating multiple profile fields at once