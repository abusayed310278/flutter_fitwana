# FitwNata Project Documentation

## Project Overview
FitwNata is a comprehensive fitness and wellness platform that connects users with coaches and nutritionists. The platform offers personalized workout plans, nutrition guidance, appointment booking, and an integrated shop for fitness products.

## System Architecture
The application follows a modular Flutter architecture with clear separation of concerns:

```
lib/
├── admin/                 # Admin panel components
├── core/                  # Core services, constants, and models
├── features/              # Feature modules
│   ├── auth/              # Authentication system
│   ├── booking/           # Appointment booking system
│   ├── dashboard/         # Main dashboard navigation
│   ├── onboarding/        # User onboarding flow
│   ├── profile/           # User profile and subscription management
│   ├── shop/              # E-commerce functionality
│   └── workout/           # Workout tracking features
├── localization/          # Multi-language support
├── services/              # Shared services
└── main.dart             # Application entry point
```

## Key Features Implementation

### 1. User App Functional Flow

#### Registration & Authentication
- Email/password registration
- Social login integration
- Secure token-based authentication

#### Onboarding Process
- Personalized questionnaire with 11 questions
- Gender, health conditions, workout preferences
- Training location, fitness goals, equipment availability
- Nutrition knowledge level and recipe preferences

#### Subscription Management
- Multiple subscription tiers (Basic, Pro, Premium)
- Stripe payment integration
- Plan swapping and cancellation
- Billing history tracking

#### Content Access
- Personalized workout recommendations
- Nutrition plans and recipes
- Educational articles and videos
- Progress tracking and journaling

#### Appointment Booking
- Coach discovery and selection
- Availability calendar integration
- Session booking and management
- Rescheduling and cancellation

#### Shop Integration
- Product browsing and search
- Shopping cart functionality
- Secure checkout with Stripe
- Order tracking and notifications

### 2. Coach/Nutritionist Panel

#### Dashboard
- Session overview and scheduling
- Client progress monitoring
- Feedback management

#### Appointment Management
- Calendar view (daily/weekly/monthly)
- Session approval and rescheduling
- Availability settings

#### Content Management
- Workout video uploads
- Nutrition tip creation
- Blog post publishing
- Audience targeting

#### Client Management
- Workout/nutrition history
- Performance notes
- Follow-up scheduling

### 3. Admin Panel

#### Dashboard Analytics
- User statistics and growth metrics
- Revenue tracking and reporting
- Content performance analysis
- Subscription metrics

#### User Management
- User account editing and suspension
- Password reset capabilities
- Role assignment and permissions

#### Content Management
- Global content creation and editing
- Categorization and tagging
- Publication scheduling

#### Shop Management
- Product inventory control
- Order status updates
- Delivery tracking

#### Reporting
- Subscription analytics
- User activity reports
- Financial summaries
- Data export functionality

## Technical Implementation

### Payment Processing
- Stripe integration for subscription and shop payments
- Secure payment intent handling
- Card payment processing
- Payment status management

### Notifications
- Firebase Cloud Messaging for push notifications
- Local notifications for reminders
- Topic-based subscription management
- Background message handling

### Localization
- Multi-language support (English, Arabic, French)
- RTL language support for Arabic
- Dynamic language switching
- Translation management

### Data Management
- RESTful API integration
- Local data caching
- Reactive state management with GetX
- Error handling and validation

## API Endpoints

### Authentication
- `POST /register` - User registration
- `POST /login` - User login
- `POST /logout` - User logout
- `POST /refresh-token` - Token refresh

### Onboarding
- `GET /onboarding/questions` - Get onboarding questions
- `POST /onboarding/submit` - Submit onboarding answers
- `GET /onboarding/recommendations` - Get recommendations

### Profile Management
- `GET /profile` - Get user profile
- `PUT /profile` - Update user profile
- `POST /profile/avatar` - Upload avatar

### Subscription
- `GET /plans` - Get subscription plans
- `GET /subscription` - Get user subscription
- `POST /subscription/subscribe` - Subscribe to plan
- `POST /subscription/cancel` - Cancel subscription

### Workouts
- `GET /workouts` - Get workouts
- `GET /workouts/recommended` - Get recommended workouts
- `POST /workouts/{id}/complete` - Mark workout complete

### Nutrition
- `GET /nutrition/meal-plans` - Get meal plans
- `GET /nutrition/recipes` - Get recipes

### Appointments
- `GET /appointments/coaches` - Get coaches
- `GET /appointments/coaches/{id}/availability` - Get coach availability
- `POST /appointments` - Book appointment
- `GET /appointments/upcoming` - Get upcoming appointments

### Shop
- `GET /shop/products` - Get products
- `GET /shop/categories` - Get categories
- `POST /shop/cart/add` - Add to cart
- `POST /shop/checkout` - Process checkout

### Admin
- `GET /admin/dashboard/kpis` - Get dashboard metrics
- `GET /admin/users/stats` - Get user statistics
- `GET /admin/revenue/stats` - Get revenue statistics
- `GET /admin/content/performance` - Get content performance
- `PUT /admin/shop/products/{id}/stock` - Update product stock

## Dependencies

### Core Dependencies
- `flutter_stripe` - Payment processing
- `firebase_messaging` - Push notifications
- `flutter_local_notifications` - Local notifications
- `dio` - HTTP client
- `get` - State management and navigation
- `shared_preferences` - Local storage
- `intl` - Internationalization

### Development Dependencies
- `flutter_lints` - Code linting
- `flutter_test` - Testing framework

## Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 2.17+
- Android Studio or VS Code
- Firebase project for notifications

### Installation
1. Clone the repository
2. Run `flutter pub get`
3. Configure Stripe and Firebase credentials
4. Run `flutter run`

### Building for Production
- Android: `flutter build apk`
- iOS: `flutter build ios`
- Web: `flutter build web`

## Contributing
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License
This project is proprietary and confidential. All rights reserved.