# Appointment Controller API Documentation

## Overview
The AppointmentController handles all appointment-related functionality in the Fitwnata application. This includes creating, retrieving, updating, and canceling appointments between users and fitness professionals (coaches/nutritionists).

## Base Path
```
/api/v1/appointments
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### Appointment
```json
{
  "id": 1,
  "user_id": 8,
  "coach_id": 3,
  "nutritionist_id": null,
  "appointment_type": "fitness_consultation",
  "scheduled_at": "2025-09-01 10:00:00",
  "duration_minutes": 60,
  "status": "confirmed",
  "notes": "Initial fitness assessment and goal setting session",
  "created_at": "2025-08-30T02:10:10.000000Z",
  "updated_at": "2025-08-30T02:10:10.000000Z",
  "coach": {
    "id": 3,
    "name": "Mike Johnson",
    "email": "mike.coach@fitwnata.com"
    // ... other coach fields
  },
  "nutritionist": null
}
```

### Professional Availability
```json
{
  "day_of_week": "Monday",
  "start_time": "09:00:00",
  "end_time": "17:00:00",
  "is_blocked": false,
  "blocked_date": null,
  "notes": "Regular availability"
}
```

## API Endpoints

### 1. Get User Appointments
**GET** `/appointments`

Get a paginated list of all appointments for the authenticated user.

#### Response
```json
{
  "success": true,
  "message": "Appointments retrieved successfully",
  "data": [
    // ... array of appointments
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 10,
    "per_page": 15,
    "total": 150,
    "from": 1,
    "to": 15,
    "has_more_pages": true
  }
}
```

### 2. Create New Appointment
**POST** `/appointments`

Create a new appointment with a coach or nutritionist.

#### Request Body
```json
{
  "coach_id": 3,
  "appointment_type": "fitness_consultation",
  "scheduled_at": "2025-09-15 10:00:00",
  "duration_minutes": 60,
  "notes": "Initial consultation"
}
```

#### Validation Rules
- Either `coach_id` or `nutritionist_id` must be provided (but not both)
- `appointment_type` is required
- `scheduled_at` must be a future date
- `duration_minutes` must be between 15 and 180

#### Response
```json
{
  "success": true,
  "message": "Appointment created successfully",
  "data": {
    // ... appointment object with coach/nutritionist relation
  }
}
```

### 3. Get Available Coaches
**GET** `/appointments/coaches`

Get a list of all available coaches with their availabilities.

#### Response
```json
{
  "success": true,
  "message": "Available coaches retrieved",
  "data": [
    // ... array of coaches with availabilities
  ]
}
```

### 4. Get Available Nutritionists
**GET** `/appointments/nutritionists`

Get a list of all available nutritionists with their availabilities.

#### Response
```json
{
  "success": true,
  "message": "Available nutritionists retrieved",
  "data": [
    // ... array of nutritionists with availabilities
  ]
}
```

### 5. Get All Available Professionals
**GET** `/appointments/professionals`

Get a list of all available professionals (coaches and nutritionists) with their availabilities.

#### Response
```json
{
  "success": true,
  "message": "Available professionals retrieved",
  "data": [
    {
      "id": 3,
      "name": "Mike Johnson",
      "email": "mike.coach@fitwnata.com",
      "type": "coach",
      "availabilities": [
        // ... array of availability objects
      ]
    }
  ]
}
```

### 6. Get Professional Availability
**GET** `/appointments/coaches/{coach}/availability` or `/appointments/nutritionists/{nutritionist}/availability`

Get the availability schedule for a specific professional.

#### Response
```json
{
  "success": true,
  "message": "Professional availability retrieved",
  "data": [
    {
      "day_of_week": "Monday",
      "start_time": "09:00:00",
      "end_time": "17:00:00",
      "is_blocked": false,
      "blocked_date": null,
      "notes": "Regular availability"
    }
  ]
}
```

### 7. Get Appointment Details
**GET** `/appointments/{appointment}`

Get details of a specific appointment.

#### Response
```json
{
  "success": true,
  "message": "Appointment details retrieved",
  "data": {
    // ... appointment object with relations
  }
}
```

### 8. Update Appointment
**PUT** `/appointments/{appointment}`

Update an existing appointment.

#### Request Body
```json
{
  "scheduled_at": "2025-09-16 11:00:00",
  "notes": "Updated notes"
}
```

#### Response
```json
{
  "success": true,
  "message": "Appointment updated successfully",
  "data": {
    // ... updated appointment object
  }
}
```

### 9. Cancel Appointment
**DELETE** `/appointments/{appointment}`

Cancel an appointment (changes status to 'cancelled').

#### Response
```json
{
  "success": true,
  "message": "Appointment cancelled successfully",
  "data": null
}
```

### 10. Get Upcoming Appointments
**GET** `/appointments/upcoming`

Get all upcoming appointments for the authenticated user.

#### Response
```json
{
  "success": true,
  "message": "Upcoming appointments retrieved",
  "data": [
    // ... array of upcoming appointments
  ]
}
```

### 11. Get Appointment History
**GET** `/appointments/history`

Get a paginated history of past appointments for the authenticated user.

#### Response
```json
{
  "success": true,
  "message": "Appointment history retrieved",
  "data": [
    // ... array of past appointments
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 5,
    "per_page": 10,
    "total": 45,
    "from": 1,
    "to": 10,
    "has_more_pages": true
  }
}
```

## Validation and Business Rules

1. **Professional Selection**: Either `coach_id` or `nutritionist_id` must be provided, but not both
2. **Availability Checking**: The system verifies that the professional is available at the requested time
3. **Conflict Prevention**: The system prevents double-booking professionals at the same time
4. **Future Scheduling**: All appointments must be scheduled in the future
5. **Authorization**: Users can only view, update, or cancel their own appointments
6. **Status Management**: Appointments can be cancelled but not deleted

## Error Responses

### Validation Errors
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "scheduled_at": [
      "The scheduled at must be a date after now."
    ]
  }
}
```

### Authorization Errors
```json
{
  "success": false,
  "message": "Forbidden"
}
```

### Availability Errors
```json
{
  "success": false,
  "message": "Coach is not available at the selected time"
}
```

## Appointment Statuses
- `pending`: Newly created appointment awaiting confirmation
- `confirmed`: Appointment confirmed by professional
- `rescheduled`: Appointment has been rescheduled
- `cancelled`: Appointment cancelled by user or professional
- `completed`: Appointment has been completed
- `no_show`: User did not attend the appointment

## Professional Types
- `coach`: Fitness coach for workout-related appointments
- `nutritionist`: Nutrition expert for diet-related appointments