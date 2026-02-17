# Progress Controller API Documentation

## Overview
The ProgressController handles all user progress tracking functionality in the Fitwnata application. This includes managing body measurements, progress journal entries, viewing statistics, achievements, and accessing a comprehensive progress dashboard.

## Base Path
```
/api/v1/progress
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### UserMeasurement
```json
{
  "id": 1,
  "user_id": 8,
  "date": "2025-09-01",
  "weight": 75.5,
  "height": 180,
  "body_fat_percentage": 18.5,
  "muscle_mass": 65.2,
  "waist_circumference": 85.3,
  "chest_circumference": 102.1,
  "arm_circumference": 32.4,
  "thigh_circumference": 58.7,
  "notes": "Feeling good about progress",
  "bmi": 23.3,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### ProgressJournal
```json
{
  "id": 1,
  "user_id": 8,
  "coach_id": 3,
  "entry_date": "2025-09-01",
  "entry_type": "workout",
  "title": "Leg Day Workout",
  "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
  "mood_rating": 4,
  "energy_level": 5,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z",
  "coach": {
    "id": 3,
    "name": "Mike Johnson",
    "email": "mike.coach@fitwnata.com"
  }
}
```

### ProgressDashboard
```json
{
  "latest_measurement": {
    "id": 1,
    "user_id": 8,
    "date": "2025-09-01",
    "weight": 75.5,
    "height": 180,
    "body_fat_percentage": 18.5,
    "muscle_mass": 65.2,
    "waist_circumference": 85.3,
    "chest_circumference": 102.1,
    "arm_circumference": 32.4,
    "thigh_circumference": 58.7,
    "notes": "Feeling good about progress",
    "bmi": 23.3,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z"
  },
  "recent_journal_entries": [
    {
      "id": 1,
      "user_id": 8,
      "coach_id": 3,
      "entry_date": "2025-09-01",
      "entry_type": "workout",
      "title": "Leg Day Workout",
      "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
      "mood_rating": 4,
      "energy_level": 5,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "coach": {
        "id": 3,
        "name": "Mike Johnson",
        "email": "mike.coach@fitwnata.com"
      }
    }
  ],
  "stats": {
    "total_journal_entries": 42,
    "this_week_entries": 5
  }
}
```

### ProgressStats
```json
{
  "weight_progress": [
    {
      "date": "2025-08-01",
      "weight_kg": 78.2
    },
    {
      "date": "2025-08-15",
      "weight_kg": 76.8
    },
    {
      "date": "2025-09-01",
      "weight_kg": 75.5
    }
  ],
  "journal_activity": [
    {
      "year": 2025,
      "month": 9,
      "count": 12
    },
    {
      "year": 2025,
      "month": 8,
      "count": 30
    }
  ]
}
```

### Achievement
```json
{
  "id": "journal_week",
  "title": "Weekly Warrior",
  "description": "Logged 7 journal entries",
  "icon": "journal",
  "earned_at": "2025-08-20T10:00:00.000000Z"
}
```

## API Endpoints

### 1. Get Progress Dashboard
**GET** `/progress/dashboard`

Get a comprehensive overview of user progress including latest measurements, recent journal entries, and statistics.

#### Response
```json
{
  "success": true,
  "message": "Progress dashboard retrieved",
  "data": {
    "latest_measurement": {
      "id": 1,
      "user_id": 8,
      "date": "2025-09-01",
      "weight": 75.5,
      "height": 180,
      "body_fat_percentage": 18.5,
      "muscle_mass": 65.2,
      "waist_circumference": 85.3,
      "chest_circumference": 102.1,
      "arm_circumference": 32.4,
      "thigh_circumference": 58.7,
      "notes": "Feeling good about progress",
      "bmi": 23.3,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "recent_journal_entries": [
      {
        "id": 1,
        "user_id": 8,
        "coach_id": 3,
        "entry_date": "2025-09-01",
        "entry_type": "workout",
        "title": "Leg Day Workout",
        "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
        "mood_rating": 4,
        "energy_level": 5,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z",
        "coach": {
          "id": 3,
          "name": "Mike Johnson",
          "email": "mike.coach@fitwnata.com"
        }
      }
    ],
    "stats": {
      "total_journal_entries": 42,
      "this_week_entries": 5
    }
  }
}
```

### 2. Get User Measurements
**GET** `/progress/measurements`

Get a paginated list of all user measurements ordered by date (newest first).

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Measurements retrieved successfully",
  "data": [
    {
      "id": 1,
      "user_id": 8,
      "date": "2025-09-01",
      "weight": 75.5,
      "height": 180,
      "body_fat_percentage": 18.5,
      "muscle_mass": 65.2,
      "waist_circumference": 85.3,
      "chest_circumference": 102.1,
      "arm_circumference": 32.4,
      "thigh_circumference": 58.7,
      "notes": "Feeling good about progress",
      "bmi": 23.3,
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

### 3. Add New Measurement
**POST** `/progress/measurements`

Add a new body measurement entry or update an existing one for the same date.

#### Request Body
```json
{
  "date": "2025-09-01",
  "weight": 75.5,
  "height": 180,
  "body_fat_percentage": 18.5,
  "muscle_mass": 65.2,
  "waist_circumference": 85.3,
  "chest_circumference": 102.1,
  "arm_circumference": 32.4,
  "thigh_circumference": 58.7,
  "notes": "Feeling good about progress"
}
```

#### Validation Rules
- `date`: required, must be a valid date, cannot be in the future
- `weight`: nullable, numeric, min: 30, max: 300
- `height`: nullable, numeric, min: 100, max: 250
- `body_fat_percentage`: nullable, numeric, min: 3, max: 50
- `muscle_mass`: nullable, numeric, min: 10, max: 100
- `waist_circumference`: nullable, numeric, min: 50, max: 150
- `chest_circumference`: nullable, numeric, min: 60, max: 180
- `arm_circumference`: nullable, numeric, min: 15, max: 60
- `thigh_circumference`: nullable, numeric, min: 30, max: 80
- `notes`: nullable, string, max: 1000

#### Response
```json
{
  "success": true,
  "message": "Measurement saved successfully",
  "data": {
    "id": 1,
    "user_id": 8,
    "date": "2025-09-01",
    "weight": 75.5,
    "height": 180,
    "body_fat_percentage": 18.5,
    "muscle_mass": 65.2,
    "waist_circumference": 85.3,
    "chest_circumference": 102.1,
    "arm_circumference": 32.4,
    "thigh_circumference": 58.7,
    "notes": "Feeling good about progress",
    "bmi": 23.3,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z"
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "weight": [
      "The weight must be at least 30."
    ],
    "date": [
      "The date must be a date before or equal to today."
    ]
  }
}
```

### 4. Get Journal Entries
**GET** `/progress/journal`

Get a paginated list of all progress journal entries ordered by date (newest first).

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Journal entries retrieved successfully",
  "data": [
    {
      "id": 1,
      "user_id": 8,
      "coach_id": 3,
      "entry_date": "2025-09-01",
      "entry_type": "workout",
      "title": "Leg Day Workout",
      "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
      "mood_rating": 4,
      "energy_level": 5,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "coach": {
        "id": 3,
        "name": "Mike Johnson",
        "email": "mike.coach@fitwnata.com"
      }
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

### 5. Add Journal Entry
**POST** `/progress/journal`

Create a new progress journal entry.

#### Request Body
```json
{
  "entry_date": "2025-09-01",
  "entry_type": "workout",
  "title": "Leg Day Workout",
  "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
  "mood_rating": 4,
  "energy_level": 5,
  "coach_id": 3
}
```

#### Validation Rules
- `entry_date`: required, must be a valid date, cannot be in the future
- `entry_type`: required, must be one of: workout, nutrition, wellness, measurements, goals, coach_note
- `title`: nullable, string, max: 255
- `content`: nullable, string, max: 2000
- `mood_rating`: nullable, integer, min: 1, max: 5
- `energy_level`: nullable, integer, min: 1, max: 5
- `coach_id`: nullable, must exist in users table

#### Response
```json
{
  "success": true,
  "message": "Journal entry created successfully",
  "data": {
    "id": 1,
    "user_id": 8,
    "coach_id": 3,
    "entry_date": "2025-09-01",
    "entry_type": "workout",
    "title": "Leg Day Workout",
    "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
    "mood_rating": 4,
    "energy_level": 5,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "coach": {
      "id": 3,
      "name": "Mike Johnson",
      "email": "mike.coach@fitwnata.com"
    }
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Invalid coach selected"
}
```

### 6. Update Journal Entry
**PUT** `/progress/journal/{entry}`

Update an existing journal entry.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| entry | integer | Journal entry ID |

#### Request Body
```json
{
  "title": "Updated Leg Day Workout",
  "content": "Completed 5 sets of squats and deadlifts. Felt incredibly strong today!",
  "mood_rating": 5
}
```

#### Validation Rules
- `entry_type`: sometimes, must be one of: workout, nutrition, wellness, measurements, goals, coach_note
- `title`: sometimes, string, max: 255
- `content`: sometimes, string, max: 2000
- `mood_rating`: sometimes, integer, min: 1, max: 5
- `energy_level`: sometimes, integer, min: 1, max: 5

#### Response
```json
{
  "success": true,
  "message": "Journal entry updated successfully",
  "data": {
    "id": 1,
    "user_id": 8,
    "coach_id": 3,
    "entry_date": "2025-09-01",
    "entry_type": "workout",
    "title": "Updated Leg Day Workout",
    "content": "Completed 5 sets of squats and deadlifts. Felt incredibly strong today!",
    "mood_rating": 5,
    "energy_level": 5,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T11:00:00.000000Z",
    "coach": {
      "id": 3,
      "name": "Mike Johnson",
      "email": "mike.coach@fitwnata.com"
    }
  }
}
```

#### Forbidden Error Response
```json
{
  "success": false,
  "message": "You can only update your own journal entries"
}
```

### 7. Delete Journal Entry
**DELETE** `/progress/journal/{entry}`

Delete a journal entry.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| entry | integer | Journal entry ID |

#### Response
```json
{
  "success": true,
  "message": "Journal entry deleted successfully",
  "data": null
}
```

### 8. Get Progress Statistics
**GET** `/progress/stats`

Get progress statistics including weight progress over time and journal activity.

#### Response
```json
{
  "success": true,
  "message": "Progress statistics retrieved",
  "data": {
    "weight_progress": [
      {
        "date": "2025-08-01",
        "weight_kg": 78.2
      },
      {
        "date": "2025-08-15",
        "weight_kg": 76.8
      },
      {
        "date": "2025-09-01",
        "weight_kg": 75.5
      }
    ],
    "journal_activity": [
      {
        "year": 2025,
        "month": 9,
        "count": 12
      },
      {
        "year": 2025,
        "month": 8,
        "count": 30
      }
    ]
  }
}
```

### 9. Get Achievements
**GET** `/progress/achievements`

Get user achievements based on progress activity.

#### Response
```json
{
  "success": true,
  "message": "Achievements retrieved successfully",
  "data": [
    {
      "id": "journal_week",
      "title": "Weekly Warrior",
      "description": "Logged 7 journal entries",
      "icon": "journal",
      "earned_at": "2025-08-20T10:00:00.000000Z"
    },
    {
      "id": "journal_month",
      "title": "Monthly Master",
      "description": "Logged 30 journal entries",
      "icon": "trophy",
      "earned_at": "2025-08-30T10:00:00.000000Z"
    }
  ]
}
```

### 10. Get Journal Entries by Type
**GET** `/progress/journal/type/{type}`

Get journal entries filtered by entry type.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| type | string | Entry type (workout, nutrition, wellness, measurements, goals, coach_note) |

#### Response
```json
{
  "success": true,
  "message": "Workout journal entries retrieved successfully",
  "data": [
    {
      "id": 1,
      "user_id": 8,
      "coach_id": 3,
      "entry_date": "2025-09-01",
      "entry_type": "workout",
      "title": "Leg Day Workout",
      "content": "Completed 5 sets of squats and deadlifts. Felt strong today!",
      "mood_rating": 4,
      "energy_level": 5,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "coach": {
        "id": 3,
        "name": "Mike Johnson",
        "email": "mike.coach@fitwnata.com"
      }
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 3,
    "per_page": 10,
    "total": 22,
    "from": 1,
    "to": 10,
    "has_more_pages": true
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Invalid entry type"
}
```

### 11. Get Coach Notes
**GET** `/progress/coach-notes`

Get all coach notes for the user.

#### Response
```json
{
  "success": true,
  "message": "Coach notes retrieved successfully",
  "data": [
    {
      "id": 5,
      "user_id": 8,
      "coach_id": 3,
      "entry_date": "2025-09-01",
      "entry_type": "coach_note",
      "title": "Weekly Feedback",
      "content": "Great progress this week! Keep focusing on form over weight.",
      "mood_rating": null,
      "energy_level": null,
      "created_at": "2025-09-01T14:00:00.000000Z",
      "updated_at": "2025-09-01T14:00:00.000000Z",
      "coach": {
        "id": 3,
        "name": "Mike Johnson",
        "email": "mike.coach@fitwnata.com"
      }
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 1,
    "per_page": 10,
    "total": 3,
    "from": 1,
    "to": 3,
    "has_more_pages": false
  }
}
```

### 12. Get Measurement Progress
**GET** `/progress/measurements/progress`

Get detailed measurement progress with trend analysis.

#### Response
```json
{
  "success": true,
  "message": "Measurement progress retrieved successfully",
  "data": {
    "weight_trend": "decreasing",
    "body_fat_trend": "decreasing",
    "muscle_mass_trend": "increasing",
    "measurements_by_date": [
      {
        "id": 1,
        "user_id": 8,
        "date": "2025-08-01",
        "weight": 78.2,
        "height": 180,
        "body_fat_percentage": 20.5,
        "muscle_mass": 62.8,
        "waist_circumference": 88.5,
        "chest_circumference": 100.2,
        "arm_circumference": 31.8,
        "thigh_circumference": 60.1,
        "notes": "Starting measurements",
        "bmi": 24.1,
        "created_at": "2025-08-01T10:00:00.000000Z",
        "updated_at": "2025-08-01T10:00:00.000000Z"
      }
    ]
  }
}
```

### 13. Update Measurement
**PUT** `/progress/measurements/{measurement}`

Update an existing measurement entry.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| measurement | integer | Measurement ID |

#### Request Body
```json
{
  "weight": 75.2,
  "notes": "Updated after re-measurement"
}
```

#### Validation Rules
- `weight`: sometimes, numeric, min: 30, max: 300
- `height`: sometimes, numeric, min: 100, max: 250
- `body_fat_percentage`: sometimes, numeric, min: 3, max: 50
- `muscle_mass`: sometimes, numeric, min: 10, max: 100
- `waist_circumference`: sometimes, numeric, min: 50, max: 150
- `chest_circumference`: sometimes, numeric, min: 60, max: 180
- `arm_circumference`: sometimes, numeric, min: 15, max: 60
- `thigh_circumference`: sometimes, numeric, min: 30, max: 80
- `notes`: sometimes, string, max: 1000

#### Response
```json
{
  "success": true,
  "message": "Measurement updated successfully",
  "data": {
    "id": 1,
    "user_id": 8,
    "date": "2025-09-01",
    "weight": 75.2,
    "height": 180,
    "body_fat_percentage": 18.5,
    "muscle_mass": 65.2,
    "waist_circumference": 85.3,
    "chest_circumference": 102.1,
    "arm_circumference": 32.4,
    "thigh_circumference": 58.7,
    "notes": "Updated after re-measurement",
    "bmi": 23.2,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T12:00:00.000000Z"
  }
}
```

### 14. Delete Measurement
**DELETE** `/progress/measurements/{measurement}`

Delete a measurement entry.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| measurement | integer | Measurement ID |

#### Response
```json
{
  "success": true,
  "message": "Measurement deleted successfully",
  "data": null
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **User Ownership**: Users can only access, modify, or delete their own measurements and journal entries
3. **Date Validation**: All date fields must be valid dates and cannot be in the future
4. **Measurement Uniqueness**: Only one measurement entry per date is allowed; subsequent entries for the same date update the existing record
5. **Entry Type Validation**: Journal entries must use one of the predefined entry types
6. **Numeric Range Validation**: All measurement fields have appropriate minimum and maximum values
7. **Text Length Validation**: Text fields have appropriate maximum lengths
8. **Coach Validation**: When a coach_id is provided for journal entries, it must reference a valid coach user
9. **Pagination**: List endpoints return paginated results (10 items per page by default)
10. **Trend Analysis**: Progress trends are calculated based on recent measurements with appropriate logic for insufficient data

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

### Forbidden Error
```json
{
  "success": false,
  "message": "You can only update your own journal entries"
}
```

### Not Found Error
```json
{
  "success": false,
  "message": "Resource not found"
}
```

## Implementation Notes

1. **Measurement Handling**:
   - Measurements are uniquely identified by date
   - Submitting a measurement for an existing date updates the record
   - Both [weight](file://d:\phpLaravel\shahzadProjects\FlutterApps\fitwnata_app\docs\database_structure.md#L79-L79) and [weight_kg](file://d:\phpLaravel\shahzadProjects\FlutterApps\fitwnata_app\docs\database_structure.md#L79-L79) fields are supported for backward compatibility
   - BMI is automatically calculated based on weight and height when both are provided

2. **Journal Entry Types**:
   - `workout`: Workout-related entries
   - `nutrition`: Nutrition and diet entries
   - `wellness`: General wellness and mental health entries
   - `measurements`: Body measurement tracking entries
   - `goals`: Goal setting and progress entries
   - `coach_note`: Notes added by coaches for the user

3. **Achievement System**:
   - Achievements are calculated based on user activity
   - Currently includes journal entry milestones (7 and 30 entries)
   - More achievements can be added based on other metrics

4. **Progress Tracking**:
   - Weight progress is tracked over time
   - Journal activity is tracked monthly
   - Trend analysis is performed on key measurements
   - Progress trends can be: increasing, decreasing, stable, or insufficient_data

5. **Coach Integration**:
   - Coaches can add notes to user journals
   - Coach information is included with journal entries when available
   - Coach validation ensures only valid coaches can be associated with entries

6. **Data Validation**:
   - All numeric fields have appropriate range validation
   - Text fields have maximum length constraints
   - Date fields are validated to prevent future dates
   - Entry types are restricted to predefined values

## Future Enhancements

1. **Advanced Analytics**:
   - Add more sophisticated progress tracking metrics
   - Implement predictive analytics for goal achievement
   - Add comparison with similar users for motivation

2. **Enhanced Achievement System**:
   - Add more achievement types based on different metrics
   - Implement achievement tiers (bronze, silver, gold)
   - Add social sharing of achievements

3. **Goal Tracking**:
   - Add explicit goal setting functionality
   - Implement progress tracking toward specific goals
   - Add reminders and notifications for goal milestones

4. **Photo Integration**:
   - Add support for progress photos
   - Implement photo comparison features
   - Add timeline view of visual progress

5. **Export Functionality**:
   - Add data export capabilities (CSV, PDF)
   - Implement report generation for coaches
   - Add sharing options for progress updates

6. **Social Features**:
   - Add friend comparison features
   - Implement progress challenges
   - Add community sharing options

7. **Integration with Wearables**:
   - Connect with fitness trackers and smartwatches
   - Automatically import measurement data
   - Sync workout data from connected devices

8. **Advanced Visualization**:
   - Add more chart types for progress visualization
   - Implement interactive dashboards
   - Add comparison views for different time periods