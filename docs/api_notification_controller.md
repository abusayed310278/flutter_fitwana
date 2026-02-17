# Notification Controller API Documentation

## Overview
The NotificationController handles all user notification functionality in the Fitwnata application. This includes retrieving notifications, marking notifications as read, marking all notifications as read, and getting unread notification counts.

## Base Path
```
/api/v1/notifications
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### Notification
```json
{
  "id": "9f57c361-5b6c-4d89-a03d-9c7d8e5b6a4f",
  "type": "App\\Notifications\\AppointmentReminder",
  "notifiable_type": "App\\Models\\User",
  "notifiable_id": 8,
  "data": {
    "message": "Your appointment with Coach Mike is tomorrow at 10:00 AM",
    "appointment_id": 5
  },
  "read_at": null,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### UnreadCountResponse
```json
{
  "unread_count": 3
}
```

## API Endpoints

### 1. Get User Notifications
**GET** `/notifications`

Get a paginated list of all notifications for the authenticated user, ordered by creation date (newest first).

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Notifications retrieved successfully",
  "data": [
    {
      "id": "9f57c361-5b6c-4d89-a03d-9c7d8e5b6a4f",
      "type": "App\\Notifications\\AppointmentReminder",
      "notifiable_type": "App\\Models\\User",
      "notifiable_id": 8,
      "data": {
        "message": "Your appointment with Coach Mike is tomorrow at 10:00 AM",
        "appointment_id": 5
      },
      "read_at": null,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 2,
    "per_page": 20,
    "total": 35,
    "from": 1,
    "to": 20,
    "has_more_pages": true
  }
}
```

### 2. Mark Notification as Read
**PUT** `/notifications/{notification}/read`

Mark a specific notification as read.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| notification | string | Notification ID (UUID) |

#### Response
```json
{
  "success": true,
  "message": "Notification marked as read",
  "data": null
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Notification not found"
}
```

### 3. Mark All Notifications as Read
**PUT** `/notifications/read-all`

Mark all unread notifications for the authenticated user as read.

#### Response
```json
{
  "success": true,
  "message": "All notifications marked as read",
  "data": null
}
```

### 4. Get Unread Notifications Count
**GET** `/notifications/unread-count`

Get the count of unread notifications for the authenticated user.

#### Response
```json
{
  "success": true,
  "message": "Unread count retrieved",
  "data": {
    "unread_count": 3
  }
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **User Ownership**: Users can only access their own notifications
3. **Pagination**: Notifications are paginated with 20 items per page by default
4. **Ordering**: Notifications are ordered by creation date, newest first
5. **Read Status**: Marking a notification as read sets the `read_at` timestamp
6. **Bulk Operations**: Marking all notifications as read affects only currently unread notifications

## Error Responses

### Not Found Error
```json
{
  "success": false,
  "message": "Notification not found"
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

1. **Notification Types**: The system supports various notification types such as:
   - Appointment reminders
   - Workout plan updates
   - Nutrition plan recommendations
   - Subscription expiration warnings
   - New message alerts
   - Achievement unlocks

2. **Data Structure**: The `data` field in notifications contains type-specific information:
   - For appointment reminders: appointment details and scheduling information
   - For workout updates: workout plan information
   - For nutrition recommendations: meal plan details
   - For subscription warnings: plan details and renewal information

3. **Read Status Management**: 
   - Unread notifications have a `null` value for `read_at`
   - Read notifications have a timestamp in `read_at`
   - Bulk read operations update all unread notifications at once

4. **Performance Considerations**:
   - Notifications are paginated to prevent large response payloads
   - Indexes should be in place on `notifiable_type`, `notifiable_id`, and `read_at` columns
   - The unread count query should be optimized for frequent access

## Future Enhancements

1. **Notification Categories**: Add support for categorizing notifications (appointments, workouts, nutrition, etc.)
2. **Filtering Options**: Allow filtering notifications by type, date range, or read status
3. **Bulk Actions**: Add support for bulk marking as read/unread based on filters
4. **Notification Preferences**: Allow users to customize which types of notifications they receive
5. **Push Notification Integration**: Connect with mobile push notification services
6. **Email Notifications**: Add email notification capabilities for important alerts
7. **Notification Templates**: Create a system for managing notification templates
8. **Scheduling**: Add support for scheduling future notifications