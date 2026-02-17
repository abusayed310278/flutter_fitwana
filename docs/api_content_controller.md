# Content Controller API Documentation

## Overview
The ContentController handles all general content-related functionality in the Fitwnata application. This includes retrieving featured content for app preview, articles, videos, tips, and managing user interactions with content such as likes and bookmarks.

## Base Path
```
/api/v1/content
```

## Authentication
Most endpoints are publicly accessible. The like, bookmark, and bookmarks endpoints require authentication.

## Data Models

### Featured Content Response
```json
{
  "featured_articles": [
    {
      "id": 1,
      "title": "The Benefits of Regular Exercise",
      "slug": "the-benefits-of-regular-exercise",
      "body": "<p>Regular exercise has numerous benefits...</p>",
      "author_id": 5,
      "published_at": "2025-09-01T10:00:00.000000Z",
      "created_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "app_info": {
    "name": "FitwNata",
    "description": "Your personal fitness and wellness companion",
    "features": [
      "Personalized workout plans",
      "Nutrition guidance",
      "Coach consultations",
      "Progress tracking",
      "Wellness products"
    ]
  }
}
```

### Article
```json
{
  "id": 1,
  "title": "The Benefits of Regular Exercise",
  "slug": "the-benefits-of-regular-exercise",
  "body": "<p>Regular exercise has numerous benefits for both physical and mental health...</p>",
  "author_id": 5,
  "published_at": "2025-09-01T10:00:00.000000Z",
  "created_at": "2025-09-01T10:00:00.000000Z",
  "author": {
    "id": 5,
    "name": "Dr. Sarah Johnson"
  }
}
```

### Video
```json
{
  "id": 1,
  "title": "10-Minute Morning Workout",
  "description": "Start your day with this energizing routine",
  "duration": "10:00",
  "thumbnail": "videos/thumbs/morning-workout.jpg",
  "url": "videos/morning-workout.mp4",
  "category": "workout"
}
```

### Tip
```json
{
  "id": 1,
  "title": "Stay Hydrated",
  "content": "Drink at least 8 glasses of water daily to maintain optimal hydration.",
  "category": "general",
  "icon": "water-drop"
}
```

### Like Response
```json
{
  "article_id": 1,
  "is_liked": true,
  "likes_count": 1
}
```

### Bookmark Response
```json
{
  "article_id": 1,
  "is_bookmarked": true
}
```

## API Endpoints

### 1. Get Featured Content
**GET** `/content/featured`

Get featured content for app preview, including recent articles and app information.

#### Response
```json
{
  "success": true,
  "message": "Featured content retrieved",
  "data": {
    "featured_articles": [
      {
        "id": 1,
        "title": "The Benefits of Regular Exercise",
        "slug": "the-benefits-of-regular-exercise",
        "body": "<p>Regular exercise has numerous benefits...</p>",
        "author_id": 5,
        "published_at": "2025-09-01T10:00:00.000000Z",
        "created_at": "2025-09-01T10:00:00.000000Z"
      }
    ],
    "app_info": {
      "name": "FitwNata",
      "description": "Your personal fitness and wellness companion",
      "features": [
        "Personalized workout plans",
        "Nutrition guidance",
        "Coach consultations",
        "Progress tracking",
        "Wellness products"
      ]
    }
  }
}
```

### 2. Get Articles
**GET** `/content/articles`

Get a paginated list of all published articles.

#### Query Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| search | string | Search term to filter articles by title or body |
| page | integer | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Articles retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "The Benefits of Regular Exercise",
      "slug": "the-benefits-of-regular-exercise",
      "body": "<p>Regular exercise has numerous benefits...</p>",
      "author_id": 5,
      "published_at": "2025-09-01T10:00:00.000000Z",
      "created_at": "2025-09-01T10:00:00.000000Z"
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

### 3. Get Article Details
**GET** `/content/articles/{article}`

Get details of a specific article.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| article | integer | Article ID |

#### Response
```json
{
  "success": true,
  "message": "Article details retrieved",
  "data": {
    "id": 1,
    "title": "The Benefits of Regular Exercise",
    "slug": "the-benefits-of-regular-exercise",
    "body": "<p>Regular exercise has numerous benefits for both physical and mental health...</p>",
    "author_id": 5,
    "published_at": "2025-09-01T10:00:00.000000Z",
    "created_at": "2025-09-01T10:00:00.000000Z",
    "author": {
      "id": 5,
      "name": "Dr. Sarah Johnson"
    }
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Article not found"
}
```

### 4. Get Videos
**GET** `/content/videos`

Get a list of fitness videos.

#### Response
```json
{
  "success": true,
  "message": "Videos retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "10-Minute Morning Workout",
      "description": "Start your day with this energizing routine",
      "duration": "10:00",
      "thumbnail": "videos/thumbs/morning-workout.jpg",
      "url": "videos/morning-workout.mp4",
      "category": "workout"
    }
  ]
}
```

### 5. Get Tips
**GET** `/content/tips`

Get a list of fitness tips.

#### Response
```json
{
  "success": true,
  "message": "Tips retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Stay Hydrated",
      "content": "Drink at least 8 glasses of water daily to maintain optimal hydration.",
      "category": "general",
      "icon": "water-drop"
    }
  ]
}
```

### 6. Like Article
**POST** `/content/articles/{article}/like`

Like an article.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| article | integer | Article ID |

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Response
```json
{
  "success": true,
  "message": "Article liked successfully",
  "data": {
    "article_id": 1,
    "is_liked": true,
    "likes_count": 1
  }
}
```

### 7. Bookmark Article
**POST** `/content/articles/{article}/bookmark`

Bookmark an article.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| article | integer | Article ID |

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Response
```json
{
  "success": true,
  "message": "Article bookmarked successfully",
  "data": {
    "article_id": 1,
    "is_bookmarked": true
  }
}
```

### 8. Get User Bookmarks
**GET** `/content/bookmarks`

Get a user's bookmarked articles.

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Response
```json
{
  "success": true,
  "message": "Bookmarks retrieved successfully",
  "data": []
}
```

## Validation and Business Rules

1. **Featured Content**: Returns the 3 most recent published articles along with app information
2. **Article Search**: Searches articles by title or body content when the search parameter is provided
3. **Article Access**: Only published articles are accessible (those with a published_at timestamp)
4. **Video Content**: Currently returns sample video data; in production, this would connect to a Video model
5. **Tips Content**: Returns sample fitness tips; in production, this would connect to a Tip model
6. **User Interactions**: Like and bookmark functionality currently returns mock data; in production, this would connect to UserLike and UserBookmark models
7. **Authentication**: Like, bookmark, and bookmarks endpoints require user authentication

## Error Responses

### Not Found Error
```json
{
  "success": false,
  "message": "Article not found"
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

1. **Video Model**: Currently returns sample data. In a production environment, you would implement a Video model with appropriate database table
2. **Tip Model**: Currently returns sample data. In a production environment, you would implement a Tip model with appropriate database table
3. **User Interactions**: The like and bookmark functionality currently returns mock data. In a production environment:
   - Create a `user_likes` table to track article likes
   - Create a `user_bookmarks` table to track article bookmarks
   - Implement proper relationship counting for likes
4. **Pagination**: Article listings use Laravel's pagination with 10 items per page
5. **Search**: Article search uses simple LIKE queries on title and body fields

## Future Enhancements

1. **Video Model**: Implement a proper Video model with database storage
2. **Tip Model**: Implement a proper Tip model with database storage
3. **User Interactions**: Implement actual UserLike and UserBookmark models with database storage
4. **Content Categories**: Add category filtering for videos and tips
5. **Content Recommendations**: Add personalized content recommendations based on user preferences