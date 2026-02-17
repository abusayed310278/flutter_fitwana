# Fitwnata API Documentation

## Base Configuration
**Base URL:** `http://https://fitw.devdioxide.com/api/v1`  
**Timeout:** 30 seconds (connect/receive/send)

## Authentication
All authenticated endpoints require Bearer token in headers:
```
Authorization: Bearer {access_token}
```

## Response Format

### Success Responses
All successful API responses follow this standardized format:
```json
{
  "success": true,
  "message": "Success message",
  "data": {...}
}
```

### Error Responses
All error API responses follow this standardized format:
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

### Pagination
Paginated responses include additional pagination metadata:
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

For detailed information about API response handlers, see [API Response Handlers Documentation](api_response_handlers.md).

For information about the Base API Controller that provides these response methods, see [Base API Controller Documentation](api_base_controller.md).

For information about the User Profile endpoints, see [User Profile Controller Documentation](api_user_profile_controller.md).

For information about the Workout endpoints, see [Workout API Documentation](api_workout_controller.md).

## Data Models

### User
Represents a user in the system with authentication and profile information.
- id (integer): Unique identifier
- name (string): User's full name
- email (string): Email address
- username (string, optional): Username
- gender (string, optional): Gender
- date_of_birth (string, optional): Date of birth (YYYY-MM-DD)
- weight_kg (number, optional): Weight in kilograms
- height_cm (number, optional): Height in centimeters
- fitness_goals (array, optional): List of fitness goals
- health_conditions (array, optional): List of health conditions
- avatar (string, optional): Avatar image URL
- created_at (datetime, optional): Account creation timestamp
- updated_at (datetime, optional): Last update timestamp
- roles (array, optional): User roles
- email_verified_at (datetime, optional): Email verification timestamp

### UserProfile
Detailed fitness profile including goals, preferences, and health conditions.
- id (integer): Unique identifier
- user_id (integer): Reference to User
- username (string): Username
- gender (string): Gender
- date_of_birth (string): Date of birth (YYYY-MM-DD)
- health_conditions (array): List of health conditions
- preferred_workout_types (array): Preferred workout types
- training_location (string): Preferred training location
- fitness_goals (array): Fitness goals
- training_level (string): Training level
- weekly_training_objective (string): Weekly training objective
- equipment_availability (array): Available equipment
- nutrition_knowledge_level (string): Nutrition knowledge level
- preferred_recipe_type (string): Preferred recipe type
- weight_kg (number): Weight in kilograms
- height_cm (number): Height in centimeters
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Workout
Structured workout routines with different levels and types.
- id (integer): Unique identifier
- title (string): Workout title
- description (string): Workout description
- level (string): Difficulty level
- duration (integer): Duration in minutes
- type (string): Workout type
- equipment (string): Required equipment
- calories_burned (integer): Estimated calories burned
- is_premium (boolean): Premium content flag
- instructions (string): Workout instructions
- thumbnail_url (string, optional): Thumbnail image URL
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Exercise
Individual exercises with instructions and difficulty levels.
- id (integer): Unique identifier
- name (string): Exercise name
- description (string): Exercise description
- muscle_group (string): Target muscle group
- difficulty (string): Difficulty level
- equipment (string): Required equipment
- instructions (string): Exercise instructions
- video_url (string, optional): Instructional video URL
- tips (string, optional): Exercise tips
- equipment_needed (string, optional): Equipment needed
- calories_per_rep_or_second (number, optional): Calories burned per rep/second
- status (integer): Exercise status
- created_by (integer, optional): Creator user ID
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### MealPlan
Structured nutrition plans with different goals.
- id (integer): Unique identifier
- title (string): Meal plan title
- description (string): Meal plan description
- duration_days (integer): Duration in days
- total_calories (integer): Total daily calories
- difficulty (string): Difficulty level
- goal (string): Nutrition goal
- is_premium (boolean): Premium content flag
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Recipe
Individual recipes with nutritional information.
- id (integer): Unique identifier
- title (string): Recipe title
- description (string): Recipe description
- instructions (array): Cooking instructions
- ingredients (array): List of ingredients
- prep_time (integer): Preparation time in minutes
- cook_time (integer): Cooking time in minutes
- servings (integer): Number of servings
- calories (integer): Calories per serving
- protein (number): Protein content
- carbs (number): Carbohydrate content
- fat (number): Fat content
- difficulty (string): Difficulty level
- tags (array): Recipe tags
- is_premium (boolean): Premium content flag
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Appointment
Booking system for coach/nutritionist sessions.
- id (integer): Unique identifier
- user_id (integer): User who booked the appointment
- coach_id (integer): Coach for the appointment
- nutritionist_id (integer, optional): Nutritionist for the appointment
- appointment_type (string): Type of appointment
- scheduled_at (datetime): Scheduled date and time
- duration_minutes (integer): Duration in minutes
- status (string): Appointment status
- notes (string, optional): Additional notes
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Product
Fitness-related products for sale.
- id (integer): Unique identifier
- name (string): Product name
- slug (string): URL-friendly name
- description (string): Product description
- short_description (string): Short product description
- price (number): Product price
- sale_price (number, optional): Sale price
- sku (string): Stock keeping unit
- stock_quantity (integer): Available stock quantity
- images (array, optional): Product images
- specifications (object, optional): Product specifications
- is_featured (boolean): Featured product flag
- is_active (boolean): Active product flag
- weight (number, optional): Product weight
- dimensions (object, optional): Product dimensions
- meta_title (string): SEO meta title
- meta_description (string): SEO meta description
- category_id (integer): Product category ID
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### ProductCategory
Product categorization system.
- id (integer): Unique identifier
- name (string): Category name
- slug (string): URL-friendly name
- description (string): Category description
- image (string, optional): Category image URL
- parent_id (integer, optional): Parent category ID
- is_active (boolean): Active category flag
- sort_order (integer): Display order
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### SubscriptionPlan
Membership/plan subscriptions with pricing tiers.
- id (integer): Unique identifier
- name (string): Plan name
- slug (string): URL-friendly name
- stripe_plan_id (string, optional): Stripe plan identifier
- price (number): Plan price
- interval (string): Billing interval (month/year)
- type (string): Plan type
- description (string): Plan description
- features (array): List of plan features
- is_active (boolean): Active plan flag
- is_popular (boolean): Popular plan flag
- trial_days (integer): Trial period in days
- sort_order (integer): Display order
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### Subscription
User's active subscription to a plan.
- id (integer): Unique identifier
- user_id (integer): User ID
- plan_id (integer): Subscription plan ID
- stripe_id (string): Stripe subscription identifier
- stripe_status (string): Stripe subscription status
- stripe_price (string, optional): Stripe price identifier
- quantity (integer): Subscription quantity
- trial_ends_at (datetime, optional): Trial end timestamp
- ends_at (datetime, optional): Subscription end timestamp
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### ProgressJournal
User's fitness journey entries and progress tracking.
- id (integer): Unique identifier
- user_id (integer): User ID
- coach_id (integer, optional): Coach ID
- entry_date (string): Entry date (YYYY-MM-DD)
- entry_type (string): Entry type
- title (string): Entry title
- content (string): Entry content
- mood_rating (integer): Mood rating (1-5)
- energy_level (integer, optional): Energy level (1-5)
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

### UserMeasurement
Body measurements and progress tracking data.
- id (integer): Unique identifier
- user_id (integer): User ID
- date (string): Measurement date (YYYY-MM-DD)
- weight (number): Weight in kg
- height (number): Height in cm
- body_fat_percentage (number): Body fat percentage
- muscle_mass (number): Muscle mass
- waist_circumference (number): Waist circumference
- chest_circumference (number): Chest circumference
- arm_circumference (number): Arm circumference
- thigh_circumference (number): Thigh circumference
- notes (string): Additional notes
- bmi (number, optional): Body mass index
- created_at (datetime): Creation timestamp
- updated_at (datetime): Last update timestamp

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

For detailed information about Authentication APIs, see [Authentication API Documentation](api_auth_controller.md).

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

For detailed information about Onboarding APIs, see [Onboarding API Documentation](api_onboarding_controller.md).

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

For detailed information about Workout APIs, see [Workout API Documentation](api_workout_controller.md).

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

For detailed information about Nutrition APIs, see [Nutrition API Documentation](api_mealplan_controller.md).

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

For detailed information about Shop & E-commerce APIs, see [Shop API Documentation](api_shop_controller.md).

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

For detailed information about Subscription APIs, see [Subscription API Documentation](api_subscription_controller.md).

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

For detailed information about Progress Tracking APIs, see [Progress Tracking API Documentation](api_progress_controller.md).

### 📰 Content Management
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/content/featured` | Get featured content |
| GET | `/content/articles` | Get articles |
| GET | `/content/articles/{article}` | Get specific article |
| GET | `/content/articles/featured` | Get featured articles |
| GET | `/content/articles/search` | Search articles |
| GET | `/content/articles/{article}/related` | Get related articles |
| GET | `/content/articles/category/{category}` | Get articles by category |
| GET | `/content/articles/stats` | Get article statistics |
| GET | `/content/videos` | Get videos |
| GET | `/content/tips` | Get tips |
| POST | `/content/articles/{article}/like` | Like article |
| POST | `/content/articles/{article}/bookmark` | Bookmark article |
| GET | `/content/bookmarks` | Get user bookmarks |

For detailed information about Content Management APIs, see [Content Management API Documentation](api_content_controller.md).

### 🔔 Notifications
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/notifications` | Get notifications |
| PUT | `/notifications/{notification}/read` | Mark notification read |
| PUT | `/notifications/read-all` | Mark all notifications read |
| GET | `/notifications/unread-count` | Get unread count |

For detailed information about Notification APIs, see [Notification API Documentation](api_notification_controller.md).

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