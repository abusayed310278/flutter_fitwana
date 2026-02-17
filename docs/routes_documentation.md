# Fitwnata App Routes Documentation

## Overview
This document outlines all the routes used in the Fitwnata Flutter application, organized by feature module.

## Authentication Routes

### Login
- **Route:** `/login`
- **Type:** Authentication
- **Description:** User login screen
- **Parameters:** None

### Register
- **Route:** `/register`
- **Type:** Authentication
- **Description:** User registration screen
- **Parameters:** None

### Forgot Password
- **Route:** `/forgot-password`
- **Type:** Authentication
- **Description:** Password reset request screen
- **Parameters:** None

### Reset Password
- **Route:** `/reset-password`
- **Type:** Authentication
- **Description:** Password reset screen
- **Parameters:** token

## Onboarding Routes

### Onboarding
- **Route:** `/onboarding`
- **Type:** Onboarding
- **Description:** User onboarding flow
- **Parameters:** None

### Onboarding Questions
- **Route:** `/onboarding/questions`
- **Type:** Onboarding
- **Description:** Onboarding questionnaire
- **Parameters:** None

### Onboarding Recommendations
- **Route:** `/onboarding/recommendations`
- **Type:** Onboarding
- **Description:** Personalized recommendations based on onboarding answers
- **Parameters:** None

## Main App Routes

### Dashboard
- **Route:** `/dashboard`
- **Type:** Main
- **Description:** Main application dashboard
- **Parameters:** None

### Profile
- **Route:** `/profile`
- **Type:** Profile
- **Description:** User profile management
- **Parameters:** None

### Profile Edit
- **Route:** `/profile/edit`
- **Type:** Profile
- **Description:** Edit user profile
- **Parameters:** None

### User Profile
- **Route:** `/profile/user-profile`
- **Type:** Profile
- **Description:** Detailed user profile information
- **Parameters:** None

### Preferences
- **Route:** `/profile/preferences`
- **Type:** Profile
- **Description:** User preferences management
- **Parameters:** None

## Workouts Routes

### Workouts
- **Route:** `/workouts`
- **Type:** Workouts
- **Description:** List all workouts
- **Parameters:** None

### Workout Detail
- **Route:** `/workouts/:id`
- **Type:** Workouts
- **Description:** Detailed view of a specific workout
- **Parameters:** id (workout ID)

### Exercises
- **Route:** `/exercises`
- **Type:** Workouts
- **Description:** List all exercises
- **Parameters:** None

### Exercise Detail
- **Route:** `/exercises/:id`
- **Type:** Workouts
- **Description:** Detailed view of a specific exercise
- **Parameters:** id (exercise ID)

## Nutrition Routes

### Meal Plans
- **Route:** `/nutrition/meal-plans`
- **Type:** Nutrition
- **Description:** List all meal plans
- **Parameters:** None

### Meal Plan Detail
- **Route:** `/nutrition/meal-plans/:id`
- **Type:** Nutrition
- **Description:** Detailed view of a specific meal plan
- **Parameters:** id (meal plan ID)

### Recipes
- **Route:** `/nutrition/recipes`
- **Type:** Nutrition
- **Description:** List all recipes
- **Parameters:** None

### Recipe Detail
- **Route:** `/nutrition/recipes/:id`
- **Type:** Nutrition
- **Description:** Detailed view of a specific recipe
- **Parameters:** id (recipe ID)

### Weekly Plan
- **Route:** `/nutrition/weekly-plan`
- **Type:** Nutrition
- **Description:** User's weekly nutrition plan
- **Parameters:** None

## Appointments Routes

### Appointments
- **Route:** `/appointments`
- **Type:** Appointments
- **Description:** List user's appointments
- **Parameters:** None

### Book Appointment
- **Route:** `/appointments/book`
- **Type:** Appointments
- **Description:** Book a new appointment
- **Parameters:** None

### Appointment Detail
- **Route:** `/appointments/:id`
- **Type:** Appointments
- **Description:** Detailed view of a specific appointment
- **Parameters:** id (appointment ID)

### Coach Availability
- **Route:** `/appointments/coaches/:id/availability`
- **Type:** Appointments
- **Description:** View coach availability for booking
- **Parameters:** id (coach ID)

## Shop Routes

### Shop
- **Route:** `/shop`
- **Type:** Shop
- **Description:** Main shop page
- **Parameters:** None

### Products
- **Route:** `/shop/products`
- **Type:** Shop
- **Description:** List all products
- **Parameters:** None

### Product Detail
- **Route:** `/shop/products/:id`
- **Type:** Shop
- **Description:** Detailed view of a specific product
- **Parameters:** id (product ID)

### Categories
- **Route:** `/shop/categories`
- **Type:** Shop
- **Description:** List all product categories
- **Parameters:** None

### Category Detail
- **Route:** `/shop/categories/:id`
- **Type:** Shop
- **Description:** Products in a specific category
- **Parameters:** id (category ID)

### Cart
- **Route:** `/shop/cart`
- **Type:** Shop
- **Description:** User's shopping cart
- **Parameters:** None

### Checkout
- **Route:** `/shop/checkout`
- **Type:** Shop
- **Description:** Checkout process
- **Parameters:** None

### Orders
- **Route:** `/shop/orders`
- **Type:** Shop
- **Description:** User's order history
- **Parameters:** None

### Order Detail
- **Route:** `/shop/orders/:id`
- **Type:** Shop
- **Description:** Detailed view of a specific order
- **Parameters:** id (order ID)

## Subscription Routes

### Subscription
- **Route:** `/subscription`
- **Type:** Subscription
- **Description:** User's current subscription
- **Parameters:** None

### Plans
- **Route:** `/subscription/plans`
- **Type:** Subscription
- **Description:** Available subscription plans
- **Parameters:** None

### Plan Detail
- **Route:** `/subscription/plans/:id`
- **Type:** Subscription
- **Description:** Detailed view of a specific plan
- **Parameters:** id (plan ID)

### Billing History
- **Route:** `/subscription/billing-history`
- **Type:** Subscription
- **Description:** User's billing history
- **Parameters:** None

## Progress Tracking Routes

### Progress Dashboard
- **Route:** `/progress`
- **Type:** Progress
- **Description:** Progress tracking dashboard
- **Parameters:** None

### Measurements
- **Route:** `/progress/measurements`
- **Type:** Progress
- **Description:** Body measurements tracking
- **Parameters:** None

### Measurement Detail
- **Route:** `/progress/measurements/:id`
- **Type:** Progress
- **Description:** Detailed view of a specific measurement
- **Parameters:** id (measurement ID)

### Journal
- **Route:** `/progress/journal`
- **Type:** Progress
- **Description:** Fitness journal entries
- **Parameters:** None

### Journal Entry
- **Route:** `/progress/journal/:id`
- **Type:** Progress
- **Description:** Detailed view of a specific journal entry
- **Parameters:** id (journal entry ID)

### Statistics
- **Route:** `/progress/stats`
- **Type:** Progress
- **Description:** Progress statistics and charts
- **Parameters:** None

### Achievements
- **Route:** `/progress/achievements`
- **Type:** Progress
- **Description:** User's achievements and badges
- **Parameters:** None

## Content Routes

### Featured Content
- **Route:** `/content/featured`
- **Type:** Content
- **Description:** Featured articles and content
- **Parameters:** None

### Articles
- **Route:** `/content/articles`
- **Type:** Content
- **Description:** List all articles
- **Parameters:** None

### Article Detail
- **Route:** `/content/articles/:id`
- **Type:** Content
- **Description:** Detailed view of a specific article
- **Parameters:** id (article ID)

### Videos
- **Route:** `/content/videos`
- **Type:** Content
- **Description:** List all videos
- **Parameters:** None

### Tips
- **Route:** `/content/tips`
- **Type:** Content
- **Description:** Fitness and nutrition tips
- **Parameters:** None

### Bookmarks
- **Route:** `/content/bookmarks`
- **Type:** Content
- **Description:** User's bookmarked content
- **Parameters:** None

## Notifications Routes

### Notifications
- **Route:** `/notifications`
- **Type:** Notifications
- **Description:** User notifications
- **Parameters:** None

## Settings Routes

### Settings
- **Route:** `/settings`
- **Type:** Settings
- **Description:** Application settings
- **Parameters:** None

### Account Settings
- **Route:** `/settings/account`
- **Type:** Settings
- **Description:** Account-specific settings
- **Parameters:** None

### Privacy Settings
- **Route:** `/settings/privacy`
- **Type:** Settings
- **Description:** Privacy settings
- **Parameters:** None

### Notification Settings
- **Route:** `/settings/notifications`
- **Type:** Settings
- **Description:** Notification preferences
- **Parameters:** None

## Support Routes

### Help Center
- **Route:** `/support/help`
- **Type:** Support
- **Description:** Help and support center
- **Parameters:** None

### Contact Support
- **Route:** `/support/contact`
- **Type:** Support
- **Description:** Contact support team
- **Parameters:** None

### FAQ
- **Route:** `/support/faq`
- **Type:** Support
- **Description:** Frequently asked questions
- **Parameters:** None