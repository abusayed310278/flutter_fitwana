# Article Controller API Documentation

## Overview
The ArticleController handles all article-related functionality in the Fitwnata application. This includes retrieving published articles, searching articles, getting featured articles, and retrieving related articles based on content similarity.

## Base Path
```
/api/v1/content/articles
```

## Authentication
All endpoints are publicly accessible and do not require authentication.

## Data Models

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
  "excerpt": "Regular exercise has numerous benefits for both physical and mental health...",
  "author": {
    "id": 5,
    "name": "Dr. Sarah Johnson",
    "email": "sarah.johnson@fitwnata.com"
  }
}
```

### Article Statistics
```json
{
  "total_articles": 42,
  "this_month_articles": 5,
  "authors_count": 8,
  "latest_article": {
    "id": 45,
    "title": "5 Healthy Breakfast Recipes",
    "slug": "5-healthy-breakfast-recipes",
    "author_id": 7,
    "published_at": "2025-09-03T08:30:00.000000Z",
    "author": {
      "id": 7,
      "name": "Mike Thompson"
    }
  }
}
```

## API Endpoints

### 1. Get Published Articles
**GET** `/content/articles`

Get a paginated list of all published articles, ordered by publication date (newest first).

#### Query Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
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
      "created_at": "2025-09-01T10:00:00.000000Z",
      "author": {
        "id": 5,
        "name": "Dr. Sarah Johnson"
      }
    }
  ],
  "meta": {
    "current_page": 1,
    "last_page": 5,
    "per_page": 10,
    "total": 42,
    "from": 1,
    "to": 10,
    "next_page_url": "http://https://fitw.devdioxide.com/api/v1/content/articles?page=2",
    "prev_page_url": null
  }
}
```

### 2. Get Article by Slug or ID
**GET** `/content/articles/{identifier}`

Get a specific article by its slug or ID.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| identifier | string/integer | Article slug (string) or ID (integer) |

#### Response
```json
{
  "success": true,
  "message": "Article retrieved successfully",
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
      "name": "Dr. Sarah Johnson",
      "email": "sarah.johnson@fitwnata.com"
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

### 3. Get Featured Articles
**GET** `/content/articles/featured`

Get a list of featured articles (currently the 5 most recent published articles).

#### Response
```json
{
  "success": true,
  "message": "Featured articles retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "The Benefits of Regular Exercise",
      "slug": "the-benefits-of-regular-exercise",
      "body": "<p>Regular exercise has numerous benefits for both physical and mental health...</p>",
      "author_id": 5,
      "published_at": "2025-09-01T10:00:00.000000Z",
      "excerpt": "Regular exercise has numerous benefits for both physical and mental health..."
    }
  ]
}
```

### 4. Search Articles
**GET** `/content/articles/search`

Search for articles by query term in title or body content.

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| q | string | Yes | Search query term |

#### Response
```json
{
  "success": true,
  "message": "Search results retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "The Benefits of Regular Exercise",
      "slug": "the-benefits-of-regular-exercise",
      "body": "<p>Regular exercise has numerous benefits...</p>",
      "author_id": 5,
      "published_at": "2025-09-01T10:00:00.000000Z",
      "author": {
        "id": 5,
        "name": "Dr. Sarah Johnson"
      }
    }
  ],
  "meta": {
    "current_page": 1,
    "last_page": 2,
    "per_page": 10,
    "total": 15,
    "from": 1,
    "to": 10,
    "next_page_url": "http://https://fitw.devdioxide.com/api/v1/content/articles/search?q=exercise&page=2",
    "prev_page_url": null
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Search query is required"
}
```

### 5. Get Related Articles
**GET** `/content/articles/{id}/related`

Get articles related to a specific article based on similar keywords in the title.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| id | integer | Article ID |

#### Response
```json
{
  "success": true,
  "message": "Related articles retrieved successfully",
  "data": [
    {
      "id": 3,
      "title": "Advanced Workout Techniques",
      "slug": "advanced-workout-techniques",
      "body": "<p>Take your fitness to the next level with these advanced techniques...</p>",
      "author_id": 5,
      "published_at": "2025-08-28T14:30:00.000000Z",
      "excerpt": "Take your fitness to the next level with these advanced techniques..."
    }
  ]
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Article not found"
}
```

### 6. Get Articles by Category
**GET** `/content/articles/category/{category}`

Get articles filtered by category (fitness, nutrition, wellness, recipes, workouts).

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| category | string | Category name (fitness, nutrition, wellness, recipes, workouts) |

#### Response
```json
{
  "success": true,
  "message": "Fitness articles retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "The Benefits of Regular Exercise",
      "slug": "the-benefits-of-regular-exercise",
      "body": "<p>Regular exercise has numerous benefits...</p>",
      "author_id": 5,
      "published_at": "2025-09-01T10:00:00.000000Z",
      "author": {
        "id": 5,
        "name": "Dr. Sarah Johnson"
      }
    }
  ],
  "meta": {
    "current_page": 1,
    "last_page": 3,
    "per_page": 10,
    "total": 25,
    "from": 1,
    "to": 10,
    "next_page_url": "http://https://fitw.devdioxide.com/api/v1/content/articles/category/fitness?page=2",
    "prev_page_url": null
  }
}
```

#### Error Response
```json
{
  "success": false,
  "message": "Invalid category"
}
```

### 7. Get Article Statistics
**GET** `/content/articles/stats`

Get statistics about articles including total count, monthly count, authors count, and latest article.

#### Response
```json
{
  "success": true,
  "message": "Article statistics retrieved successfully",
  "data": {
    "total_articles": 42,
    "this_month_articles": 5,
    "authors_count": 8,
    "latest_article": {
      "id": 45,
      "title": "5 Healthy Breakfast Recipes",
      "slug": "5-healthy-breakfast-recipes",
      "author_id": 7,
      "published_at": "2025-09-03T08:30:00.000000Z",
      "author": {
        "id": 7,
        "name": "Mike Thompson"
      }
    }
  }
}
```

## Validation and Business Rules

1. **Article Retrieval**: Articles are filtered to only show published articles
2. **Identifier Resolution**: When retrieving an article, the system first tries to find by slug, then by ID
3. **Search Functionality**: Search queries must be provided and are matched against article titles and body content
4. **Related Articles**: Related articles are determined by matching keywords in article titles (keywords longer than 3 characters)
5. **Category Filtering**: Articles are categorized by matching keywords in titles and body content since there's no dedicated category field
6. **Caching**: Featured articles are cached for 1 hour to improve performance
7. **View Tracking**: Article views are tracked with IP-based deduplication for 1 hour

## Error Responses

### Not Found Error
```json
{
  "success": false,
  "message": "Article not found"
}
```

### Validation Error
```json
{
  "success": false,
  "message": "Search query is required"
}
```

### Invalid Category Error
```json
{
  "success": false,
  "message": "Invalid category"
}
```

## Categories
- `fitness`: Articles about exercise, workouts, and physical fitness
- `nutrition`: Articles about diet, healthy eating, and nutrition science
- `wellness`: Articles about mental health, stress management, and overall wellbeing
- `recipes`: Articles containing cooking recipes and meal ideas
- `workouts`: Articles specifically about workout routines and training programs

## Caching
Featured articles are cached for 1 hour to improve performance. View tracking uses cache to prevent duplicate view counting from the same IP address within a 1-hour window.