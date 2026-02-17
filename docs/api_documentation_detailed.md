# Fitwnata API Documentation - Detailed Specification

## Base Configuration
**Base URL:** `http://https://fitw.devdioxide.com/api/v1`  
**Timeout:** 30 seconds (connect/receive/send)

## Authentication
All authenticated endpoints require Bearer token in headers:
```
Authorization: Bearer {access_token}
```

## Response Handlers
The API uses standardized response handlers to ensure consistent JSON responses across all endpoints. For detailed information about these handlers, see [API Response Handlers Documentation](api_response_handlers.md).

### Success Response Format
```json
{
  "success": true,
  "message": "Success message",
  "data": {...}
}
```

### Error Response Format
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

### Paginated Response Format
```json
{
  "success": true,
  "message": "Success message",
  "data": [...],
  "meta": {
    "current_page": 1,
    "last_page": 10,
    "per_page": 15,
    "total": 150,
    "from": 1,
    "to": 15,
    "next_page_url": "...",
    "prev_page_url": "..."
  }
}
```

## Detailed Data Models

### User
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "email_verified_at": "2025-08-30T02:10:04.000000Z",
  "social_id": null,
  "social_provider": null,
  "created_at": "2025-08-30T02:10:03.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z",
  "last_name": "Doe",
  "display_name": "John Doe",
  "whatsapp": null,
  "phone": "+1234567890",
  "bio": null,
  "profile_photo_url": null,
  "is_active": 1
}
```

### UserProfile
```json
{
  "id": 1,
  "user_id": 8,
  "username": "alice_fit",
  "gender": "female",
  "date_of_birth": "1992-05-15",
  "health_conditions": ["none"],
  "preferred_workout_types": ["cardio", "yoga", "strength_training"],
  "training_location": "home",
  "fitness_goals": ["weight_loss", "improve_endurance"],
  "training_level": "beginner",
  "weekly_training_objective": "3-4_times",
  "equipment_availability": ["dumbbells", "yoga_mat", "resistance_bands"],
  "nutrition_knowledge_level": "beginner",
  "preferred_recipe_type": "quick_easy",
  "weight_kg": 65.50,
  "height_cm": 165.00,
  "created_at": "2025-08-30T02:10:09.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z"
}
```

### Workout
```json
{
  "id": 1,
  "title": "Beginner Full Body Workout",
  "description": "A complete full-body workout perfect for beginners starting their fitness journey.",
  "level": "beginner",
  "duration": 30,
  "type": "strength",
  "equipment": "none",
  "calories_burned": 200,
  "is_premium": 0,
  "instructions": "Complete each exercise for 30 seconds with 15 seconds rest between exercises. Rest 2 minutes between rounds. Complete 3 rounds.",
  "thumbnail_url": null,
  "created_at": "2025-08-30T02:10:09.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z"
}
```

### Exercise
```json
{
  "id": 1,
  "name": "Push-ups",
  "description": "Classic bodyweight exercise for chest, shoulders, and triceps",
  "muscle_group": "chest",
  "difficulty": "beginner",
  "equipment": "none",
  "instructions": "Start in plank position, lower body until chest nearly touches floor, push back up",
  "video_url": null,
  "tips": null,
  "equipment_needed": null,
  "calories_per_rep_or_second": null,
  "status": 1,
  "created_by": null,
  "created_at": "2025-08-30T02:10:09.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z"
}
```

### MealPlan
```json
{
  "id": 1,
  "title": "7-Day Beginner Healthy Eating",
  "description": "A simple and nutritious meal plan perfect for those starting their healthy eating journey.",
  "duration_days": 7,
  "total_calories": 1800,
  "difficulty": "easy",
  "goal": "general_health",
  "is_premium": 0,
  "created_at": "2025-08-30T02:10:09.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z"
}
```

### Recipe
```json
{
  "id": 1,
  "title": "Protein Power Smoothie",
  "description": "A delicious high-protein smoothie perfect for post-workout recovery.",
  "instructions": [
    "Add all ingredients to a blender",
    "Blend until smooth and creamy",
    "Add ice cubes for desired consistency",
    "Pour into glass and enjoy immediately"
  ],
  "ingredients": [
    "1 scoop vanilla protein powder",
    "1 banana",
    "1 cup unsweetened almond milk",
    "1 tbsp almond butter",
    "1 tsp honey",
    "Ice cubes"
  ],
  "prep_time": 5,
  "cook_time": 0,
  "servings": 1,
  "calories": 280,
  "protein": 25.0,
  "carbs": 30.0,
  "fat": 8.0,
  "difficulty": "easy",
  "tags": ["protein", "smoothie", "post-workout", "quick"],
  "is_premium": 0,
  "created_at": "2025-08-30T02:10:09.000000Z",
  "updated_at": "2025-08-30T02:10:09.000000Z"
}
```

### Appointment
```json
{
  "id": 1,
  "user_id": 8,
  "coach_id": 3,
  "nutritionist_id": null,
  "appointment_type": "fitness_consultation",
  "scheduled_at": "2025-09-01T10:00:00.000000Z",
  "duration_minutes": 60,
  "status": "confirmed",
  "notes": "Initial fitness assessment and goal setting session",
  "created_at": "2025-08-30T02:10:10.000000Z",
  "updated_at": "2025-08-30T02:10:10.000000Z"
}
```

### Product
```json
{
  "id": 1,
  "name": "Meditation Cushion Premium",
  "slug": "meditation-cushion-premium",
  "description": "Premium meditation cushion made with organic cotton and buckwheat hull filling. Perfect for daily meditation practice and mindfulness sessions.",
  "short_description": "Premium organic meditation cushion for comfortable practice",
  "price": 59.99,
  "sale_price": null,
  "sku": "WEL001",
  "stock_quantity": 25,
  "images": null,
  "specifications": null,
  "is_featured": 1,
  "is_active": 1,
  "weight": null,
  "dimensions": null,
  "meta_title": "Premium Meditation Cushion - Organic Cotton",
  "meta_description": "Comfortable organic meditation cushion for mindfulness practice",
  "category_id": 1,
  "created_at": "2025-08-30T02:10:03.000000Z",
  "updated_at": "2025-08-30T02:10:03.000000Z"
}
```

### ProductCategory
```json
{
  "id": 1,
  "name": "Wellness",
  "slug": "wellness",
  "description": "Mental health products, stress management tools, sleep aids, and wellness accessories for overall well-being.",
  "image": null,
  "parent_id": null,
  "is_active": 1,
  "sort_order": 1,
  "created_at": "2025-08-30T02:10:03.000000Z",
  "updated_at": "2025-08-30T02:10:03.000000Z"
}
```

### SubscriptionPlan
```json
{
  "id": 1,
  "name": "Free Plan",
  "slug": "free-plan",
  "stripe_plan_id": null,
  "price": 0.00,
  "interval": "month",
  "type": "free",
  "description": "Start your fitness journey with basic features and limited content access.",
  "features": [
    "Access to basic workouts",
    "Limited meal plans",
    "Basic progress tracking",
    "Community support"
  ],
  "is_active": 1,
  "is_popular": 0,
  "trial_days": 0,
  "sort_order": 1,
  "created_at": "2025-08-30T02:10:10.000000Z",
  "updated_at": "2025-08-30T02:10:10.000000Z"
}
```

### Subscription
```json
{
  "id": 1,
  "user_id": 8,
  "plan_id": 1,
  "stripe_id": "sub_C160F8CC69A4F0BF2B036275",
  "stripe_status": "active",
  "stripe_price": null,
  "quantity": 1,
  "trial_ends_at": null,
  "ends_at": null,
  "created_at": "2025-08-30T02:10:10.000000Z",
  "updated_at": "2025-08-30T02:10:10.000000Z"
}
```

### ProgressJournal
```json
{
  "id": 1,
  "user_id": 8,
  "coach_id": null,
  "entry_date": "2025-07-31",
  "entry_type": "goals",
  "title": "Goal Progress Update",
  "content": "Strength goal progress: Can now bench press my body weight! Next target is 1.25x body weight.",
  "mood_rating": 3,
  "energy_level": null,
  "created_at": "2025-07-31T02:10:10.000000Z",
  "updated_at": "2025-07-31T02:10:10.000000Z"
}
```

### UserMeasurement
```json
{
  "id": 1,
  "user_id": 8,
  "date": "2025-06-01",
  "weight": 61.1,
  "height": 165.00,
  "body_fat_percentage": 26.1,
  "muscle_mass": 22.4,
  "waist_circumference": 73.4,
  "chest_circumference": 88.6,
  "arm_circumference": 26.4,
  "thigh_circumference": 52.3,
  "notes": "Consistent progress - Cardio endurance has increased",
  "bmi": null,
  "created_at": "2025-06-01T02:10:10.000000Z",
  "updated_at": "2025-06-01T02:10:10.000000Z"
}
```

## Endpoint Categories

### 🔐 Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/register` | User registration |
| POST | `/login` | User login |
| POST | `/logout` | User logout |
| POST | `/forgot-password` | Request password reset |
| POST | `/reset-password` | Reset password |
| POST | `/social-login` | Social media login |
| POST | `/refresh-token` | Refresh access token |
| GET | `/user` | Get current user |

### 👤 Profile Management
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET/PUT | `/profile` | Get/update user profile |
| POST | `/profile/avatar` | Upload profile avatar |
| GET/PUT | `/profile/preferences` | Get/update preferences |
| GET | `/profile/user-profile` | Get detailed user profile |
| PUT | `/profile/user-profile` | Update detailed user profile |

### 🎯 Onboarding
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/onboarding/questions` | Get onboarding questions |
| POST | `/onboarding/submit` | Submit onboarding answers |
| GET | `/onboarding/recommendations` | Get recommendations |
| POST | `/onboarding/complete` | Complete onboarding |

### 💪 Workouts
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/workouts` | Get all workouts |
| GET | `/workouts/recommended` | Get recommended workouts |
| GET | `/workouts/by-level` | Get workouts by difficulty |
| GET | `/workouts/by-type` | Get workouts by type |
| POST | `/workouts/{workout}/complete` | Mark workout complete |
| GET | `/workouts/{workout}/exercises` | Get workout exercises |
| GET | `/workouts/{workout}` | Get specific workout details |
| GET | `/exercises` | Get all exercises |
| GET | `/exercises/{exercise}` | Get specific exercise details |

### 🥗 Nutrition
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/nutrition/meal-plans` | Get meal plans |
| GET | `/nutrition/meal-plans/recommended` | Get recommended meal plans |
| GET | `/nutrition/recipes` | Get recipes |
| GET | `/nutrition/weekly-plan` | Get weekly nutrition plan |
| POST | `/nutrition/recipes/{recipe}/favorite` | Favorite recipe |
| GET | `/nutrition/meal-plans/{meal_plan}` | Get specific meal plan |
| GET | `/nutrition/recipes/{recipe}` | Get specific recipe |
| GET | `/nutrition/meal-plans/{meal_plan}/recipes` | Get recipes in a meal plan |

### 📅 Appointments
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET/POST | `/appointments` | List/create appointments |
| GET | `/appointments/coaches` | Get available coaches |
| GET | `/appointments/coaches/{coach}/availability` | Check coach availability |
| GET | `/appointments/upcoming` | Get upcoming appointments |
| GET | `/appointments/history` | Get appointment history |
| GET | `/appointments/{appointment}` | Get specific appointment |
| PUT | `/appointments/{appointment}` | Update appointment |
| DELETE | `/appointments/{appointment}` | Cancel appointment |
| GET | `/coach-availabilities` | Get coach availabilities |
| GET | `/coach-availabilities/{coach}` | Get specific coach availability |

### 🛒 Shop & E-commerce
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/shop/products` | Get all products |
| GET | `/shop/categories` | Get product categories |
| GET | `/shop/categories/{category}/products` | Get category products |
| POST | `/shop/cart/add` | Add item to cart |
| GET | `/shop/cart` | Get cart contents |
| PUT/DELETE | `/shop/cart/{item}` | Update/remove cart item |
| POST | `/shop/checkout` | Process checkout |
| GET | `/shop/orders` | Get user orders |
| GET | `/shop/orders/{order}` | Get specific order |
| GET | `/shop/products/{product}` | Get specific product |
| GET | `/shop/categories/{category}` | Get specific category |

### 💳 Subscriptions
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/subscription` | Get current subscription |
| POST | `/subscription/subscribe` | Create subscription |
| POST | `/subscription/cancel` | Cancel subscription |
| POST | `/subscription/resume` | Resume subscription |
| POST | `/subscription/swap` | Change subscription plan |
| PUT | `/subscription/update-payment` | Update payment method |
| GET | `/subscription/billing-history` | Get billing history |
| GET | `/plans` | Get available plans |
| GET | `/plans/{plan}` | Get specific plan details |

### 📊 Progress Tracking
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/progress/dashboard` | Get progress dashboard |
| GET/POST | `/progress/measurements` | Get/add measurements |
| GET/POST | `/progress/journal` | Get/create journal entries |
| PUT/DELETE | `/progress/journal/{entry}` | Update/delete journal entry |
| GET | `/progress/stats` | Get progress statistics |
| GET | `/progress/achievements` | Get achievements |
| GET | `/progress/measurements/{measurement}` | Get specific measurement |
| PUT | `/progress/measurements/{measurement}` | Update measurement |
| DELETE | `/progress/measurements/{measurement}` | Delete measurement |

### 📰 Content Management
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/content/featured` | Get featured content |
| GET | `/content/articles` | Get articles |
| GET | `/content/articles/{article}` | Get specific article |
| GET | `/content/videos` | Get videos |
| GET | `/content/tips` | Get tips |
| POST | `/content/articles/{article}/like` | Like article |
| POST | `/content/articles/{article}/bookmark` | Bookmark article |
| GET | `/content/bookmarks` | Get user bookmarks |

### 🔔 Notifications
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/notifications` | Get notifications |
| PUT | `/notifications/{notification}/read` | Mark notification read |
| PUT | `/notifications/read-all` | Mark all notifications read |
| GET | `/notifications/unread-count` | Get unread count |

### 📈 Analytics
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/tracking` | Send tracking data |

## Error Handling
All endpoints return standardized error responses:
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

## Response Format
Successful responses follow this structure:
```json
{
  "success": true,
  "data": {...},
  "message": "Success message"
}
```