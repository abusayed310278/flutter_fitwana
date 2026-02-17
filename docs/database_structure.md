# Fitwnata App Database Structure

## Overview
This document describes the database structure of the Fitwnata application, a comprehensive fitness and wellness platform that includes user management, workout tracking, nutrition planning, appointment scheduling, e-commerce, and subscription management.

## Database Tables

### Users and Authentication
- **users**: Core user information including personal details, authentication data, and profile information
- **user_profiles**: Detailed fitness profiles with goals, preferences, and health conditions
- **password_reset_tokens**: Password reset functionality
- **sessions**: User session management
- **roles**: User role definitions (admin, customer, coach, nutritionist)
- **permissions**: Permission definitions
- **model_has_roles**: Many-to-many relationship between users and roles
- **model_has_permissions**: Many-to-many relationship between users and permissions
- **oauth_access_tokens**: OAuth2 access tokens
- **oauth_auth_codes**: OAuth2 authorization codes
- **oauth_clients**: OAuth2 clients
- **oauth_device_codes**: OAuth2 device codes
- **oauth_refresh_tokens**: OAuth2 refresh tokens

### Fitness and Workouts
- **workouts**: Workout routines with different levels and types
- **exercises**: Individual exercises with instructions
- **workout_exercise**: Many-to-many relationship between workouts and exercises

### Nutrition
- **meal_plans**: Structured nutrition plans with different goals
- **recipes**: Individual recipes with nutritional information
- **meal_plan_recipe**: Many-to-many relationship between meal plans and recipes

### Appointments and Scheduling
- **appointments**: Booking system for coach/nutritionist sessions
- **coach_availabilities**: Coach availability schedules and blocked times

### Content Management
- **articles**: Blog articles and educational content

### E-commerce
- **products**: Fitness-related products for sale
- **product_categories**: Product categorization system
- **orders**: Customer orders
- **order_items**: Items within orders
- **order_tracking**: Order shipment tracking
- **tracking_updates**: Tracking status updates
- **order_status_updates**: Order status change history
- **product_reviews**: Customer reviews for products

### Subscriptions
- **plans**: Membership/subscription plans with pricing tiers
- **subscriptions**: User's active subscriptions to plans

### Progress Tracking
- **progress_journals**: User's fitness journey entries and progress tracking
- **user_measurements**: Body measurements and progress tracking data

### System Tables
- **cache**: Laravel cache storage
- **cache_locks**: Cache locks for concurrency control
- **failed_jobs**: Failed queue jobs for debugging
- **jobs**: Queue jobs
- **job_batches**: Batched queue jobs
- **migrations**: Database migration tracking

## Key Relationships

### User-Centric Relationships
- Each user has one profile in `user_profiles`
- Users can have multiple appointments in `appointments`
- Users can have multiple progress journal entries in `progress_journals`
- Users can have multiple measurements in `user_measurements`
- Users can place multiple orders in `orders`
- Users can have multiple subscriptions in `subscriptions`
- Users can write multiple product reviews in `product_reviews`

### Content Relationships
- Workouts are composed of multiple exercises through `workout_exercise`
- Meal plans include multiple recipes through `meal_plan_recipe`
- Articles are written by users (authors)
- Products belong to categories
- Orders contain multiple items

### Professional Relationships
- Coaches and nutritionists are users with specific roles
- Appointments connect users with coaches or nutritionists
- Coach availabilities define when coaches are available for appointments

## Data Model Categories

### User Management
Handles authentication, profiles, roles, and permissions.

### Fitness Tracking
Workouts, exercises, and progress tracking functionality.

### Nutrition Planning
Meal plans, recipes, and nutritional guidance.

### Professional Services
Appointment scheduling with coaches and nutritionists.

### E-commerce
Product catalog, shopping cart, and order processing.

### Content Management
Articles and educational resources.

### Subscription System
Membership plans and billing management.

## Sample Data Overview

The database includes sample data for:
- 17 users with various roles (admins, coaches, nutritionists, customers)
- 15 user profiles with detailed fitness information
- 8 workout routines
- 15 exercises
- 8 meal plans
- 8 recipes
- 18 products across 4 categories
- 4 subscription plans
- 15 coach availability records
- 8 appointments
- 130+ progress journal entries
- 130+ user measurements

This comprehensive dataset provides a solid foundation for the Fitwnata fitness and wellness platform.