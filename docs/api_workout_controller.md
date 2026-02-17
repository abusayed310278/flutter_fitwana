# Workout Controller API Documentation

## Overview
The WorkoutController handles all workout-related functionality in the Fitwnata application. This includes retrieving workouts, getting workout recommendations based on user profiles, filtering workouts by level, viewing workout details, accessing workout exercises, and marking workouts as completed.

## Base Path
```
/api/v1
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### Workout
```json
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
  "thumbnail_url": "https://example.com/thumbnails/beginner-cardio.jpg",
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### Exercise
```json
{
  "id": 1,
  "name": "Jumping Jacks",
  "description": "Full body cardio exercise",
  "muscle_group": "full_body",
  "difficulty": "beginner",
  "equipment": "None",
  "instructions": "Stand with feet together and arms at sides. Jump while spreading legs and raising arms overhead. Return to starting position.",
  "video_url": "https://example.com/videos/jumping-jacks.mp4",
  "tips": "Keep core engaged throughout the movement",
  "calories_per_rep_or_second": 0.2,
  "status": 1,
  "created_at": "2025-09-01T09:00:00.000000Z",
  "updated_at": "2025-09-01T09:00:00.000000Z"
}
```

### WorkoutExercise
```json
{
  "id": 1,
  "name": "Jumping Jacks",
  "description": "Full body cardio exercise",
  "muscle_group": "full_body",
  "difficulty": "beginner",
  "equipment": "None",
  "instructions": "Stand with feet together and arms at sides. Jump while spreading legs and raising arms overhead. Return to starting position.",
  "video_url": "https://example.com/videos/jumping-jacks.mp4",
  "tips": "Keep core engaged throughout the movement",
  "calories_per_rep_or_second": 0.2,
  "status": 1,
  "pivot": {
    "sets": 3,
    "reps": 15,
    "duration_seconds": 60,
    "order": 1
  },
  "created_at": "2025-09-01T09:00:00.000000Z",
  "updated_at": "2025-09-01T09:00:00.000000Z"
}
```

### WorkoutCompletion
```json
{
  "workout_id": 1,
  "completed_at": "2025-09-01T11:00:00.000000Z",
  "user_id": 8
}
```

## API Endpoints

### 1. Get All Workouts
**GET** `/workouts`

Get a paginated list of all workouts with optional filtering by level and duration.

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| level | string | No | Filter workouts by difficulty level (beginner, intermediate, advanced) |
| duration | integer | No | Filter workouts by maximum duration in minutes |
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Workouts retrieved successfully",
  "data": [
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
      "thumbnail_url": "https://example.com/thumbnails/beginner-cardio.jpg",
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

### 2. Get Recommended Workouts
**GET** `/workouts/recommended`

Get recommended workouts based on the authenticated user's profile and training level.

#### Response
```json
{
  "success": true,
  "message": "Recommended workouts retrieved",
  "data": [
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
      "thumbnail_url": "https://example.com/thumbnails/beginner-cardio.jpg",
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ]
}
```

### 3. Get Workouts by Level
**GET** `/workouts/by-level/{level}`

Get a paginated list of workouts filtered by difficulty level.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| level | string | Difficulty level (beginner, intermediate, advanced) |

#### Response
```json
{
  "success": true,
  "message": "Workouts for beginner level retrieved",
  "data": [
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
      "thumbnail_url": "https://example.com/thumbnails/beginner-cardio.jpg",
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 2,
    "per_page": 10,
    "total": 15,
    "from": 1,
    "to": 10,
    "has_more_pages": true
  }
}
```

### 4. Get Workout Details
**GET** `/workouts/{workout}`

Get detailed information about a specific workout including associated exercises.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| workout | integer | Workout ID |

#### Response
```json
{
  "success": true,
  "message": "Workout details retrieved",
  "data": {
    "id": 1,
    "title": "Beginner Cardio",
    "description": "Perfect for starting your fitness journey",
    "level": "beginner",
    "duration": 30,
    "type": "cardio",
    "equipment": "None",
    "calories_burned": 250,
    "is_premium": false,
    "thumbnail_url": "https://example.com/thumbnails/beginner-cardio.jpg",
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "exercises": [
      {
        "id": 1,
        "name": "Jumping Jacks",
        "description": "Full body cardio exercise",
        "muscle_group": "full_body",
        "difficulty": "beginner",
        "equipment": "None",
        "instructions": "Stand with feet together and arms at sides. Jump while spreading legs and raising arms overhead. Return to starting position.",
        "video_url": "https://example.com/videos/jumping-jacks.mp4",
        "tips": "Keep core engaged throughout the movement",
        "calories_per_rep_or_second": 0.2,
        "status": 1,
        "pivot": {
          "sets": 3,
          "reps": 15,
          "duration_seconds": 60,
          "order": 1
        },
        "created_at": "2025-09-01T09:00:00.000000Z",
        "updated_at": "2025-09-01T09:00:00.000000Z"
      }
    ]
  }
}
```

### 5. Get Workout Exercises
**GET** `/workouts/{workout}/exercises`

Get all exercises for a specific workout, ordered by sequence.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| workout | integer | Workout ID |

#### Response
```json
{
  "success": true,
  "message": "Workout exercises retrieved",
  "data": [
    {
      "id": 1,
      "name": "Jumping Jacks",
      "description": "Full body cardio exercise",
      "muscle_group": "full_body",
      "difficulty": "beginner",
      "equipment": "None",
      "instructions": "Stand with feet together and arms at sides. Jump while spreading legs and raising arms overhead. Return to starting position.",
      "video_url": "https://example.com/videos/jumping-jacks.mp4",
      "tips": "Keep core engaged throughout the movement",
      "calories_per_rep_or_second": 0.2,
      "status": 1,
      "pivot": {
        "sets": 3,
        "reps": 15,
        "duration_seconds": 60,
        "order": 1
      },
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    }
  ]
}
```

### 6. Mark Workout as Completed
**POST** `/workouts/{workout}/complete`

Mark a workout as completed for the authenticated user.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| workout | integer | Workout ID |

#### Response
```json
{
  "success": true,
  "message": "Workout marked as completed",
  "data": {
    "workout_id": 1,
    "completed_at": "2025-09-01T11:00:00.000000Z",
    "user_id": 8
  }
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **Workout Filtering**: Workouts can be filtered by level and maximum duration
3. **Recommendation Logic**: Recommended workouts are based on the user's training level from their profile
4. **Pagination**: List endpoints return paginated results (10 items per page by default)
5. **Exercise Ordering**: Workout exercises are returned in the order specified by the workout designer
6. **Workout Completion**: Marking a workout as completed creates a log entry for tracking purposes
7. **Relationship Loading**: Workout details include associated exercises through Eloquent relationships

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

## Implementation Notes

1. **Workout Filtering**: The index endpoint supports filtering by level and maximum duration
2. **Recommendation Algorithm**: Currently recommends workouts based on user's training level; in production, this could be enhanced with more sophisticated algorithms
3. **Exercise Details**: The exercises endpoint returns exercises with pivot data that includes workout-specific information like sets, reps, and order
4. **Workout Completion**: The markComplete endpoint currently returns mock data; in production, this should create actual workout log entries
5. **Pagination**: Uses Laravel's built-in pagination with 10 items per page
6. **Eager Loading**: Workout details include exercises to prevent N+1 query issues
7. **Level Filtering**: Supports filtering by beginner, intermediate, and advanced levels

## Future Enhancements

1. **Advanced Recommendation Engine**: 
   - Implement machine learning-based workout recommendations
   - Add collaborative filtering based on similar users
   - Include workout history in recommendation algorithm

2. **Workout Customization**:
   - Allow users to customize workout routines
   - Add exercise substitution suggestions
   - Enable workout duration adjustment

3. **Progress Tracking**:
   - Add detailed workout performance tracking
   - Implement workout history and statistics
   - Add personal records tracking

4. **Social Features**:
   - Add workout sharing capabilities
   - Implement workout challenges
   - Add community workout leaderboards

5. **Enhanced Filtering**:
   - Add filtering by equipment availability
   - Implement filtering by muscle groups
   - Add filtering by workout type (cardio, strength, flexibility)

6. **Workout Planning**:
   - Add weekly workout planning features
   - Implement workout scheduling
   - Add workout reminders and notifications

7. **Video Integration**:
   - Add workout demonstration videos
   - Implement form correction features
   - Add real-time exercise guidance

8. **Integration with Wearables**:
   - Connect with fitness trackers and smartwatches
   - Automatically import workout data
   - Sync heart rate and calorie data