# Auth Controller API Documentation

## Overview
The AuthController handles all authentication-related functionality in the Fitwnata application. This includes user registration, login, social login, logout, password reset, and token management.

## Base Path
```
/api/v1
```

## Authentication
Most endpoints in this controller do not require authentication as they are for authentication purposes. The [/user](file:///d:/phpLaravel/shahzadProjects/FlutterApps/fitwnata_app/lib/features/auth/models/user_model.dart#L29-L123) endpoint requires a Bearer token.

## Data Models

### Auth Response
```json
{
  "user": {
    "id": 1,
    "name": "John Doe",
    "email": "john.doe@example.com",
    "email_verified_at": "2025-09-01T10:00:00.000000Z",
    "avatar": "https://example.com/avatar.jpg",
    "roles": ["customer"],
    "created_at": "2025-09-01T10:00:00.000000Z"
  },
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9...",
  "token_type": "Bearer",
  "expires_at": "2025-09-02T10:00:00.000000Z",
  "onboarding_completed": false
}
```

### User
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john.doe@example.com",
  "email_verified_at": "2025-09-01T10:00:00.000000Z",
  "avatar": "https://example.com/avatar.jpg",
  "roles": ["customer"],
  "created_at": "2025-09-01T10:00:00.000000Z",
  "onboarding_completed": false
}
```

## API Endpoints

### 1. Register User
**POST** `/register`

Register a new user in the system.

#### Request Body
```json
{
  "name": "John Doe",
  "email": "john.doe@example.com",
  "password": "securepassword",
  "password_confirmation": "securepassword",
  "device_name": "iPhone 12",
  "terms_accepted": true
}
```

#### Validation Rules
- `name`: Required, string, max 255 characters
- `email`: Required, valid email format, unique, max 255 characters
- `password`: Required, string, minimum 8 characters, confirmed
- `device_name`: Required, string
- `terms_accepted`: Required, boolean, must be accepted (true)

#### Response
```json
{
  "success": true,
  "message": "Registration successful",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "email_verified_at": "2025-09-01T10:00:00.000000Z",
      "avatar": null,
      "roles": ["customer"],
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9...",
    "token_type": "Bearer",
    "expires_at": "2025-09-02T10:00:00.000000Z",
    "onboarding_completed": false
  }
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "email": [
      "The email has already been taken."
    ]
  }
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Registration failed. Please try again."
}
```

### 2. Login User
**POST** `/login`

Authenticate a user with email and password.

#### Request Body
```json
{
  "email": "john.doe@example.com",
  "password": "securepassword",
  "device_name": "iPhone 12"
}
```

#### Validation Rules
- `email`: Required, valid email format
- `password`: Required
- `device_name`: Required, string

#### Response
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "email_verified_at": "2025-09-01T10:00:00.000000Z",
      "avatar": null,
      "roles": ["customer"],
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9...",
    "token_type": "Bearer",
    "expires_at": "2025-09-02T10:00:00.000000Z",
    "onboarding_completed": false
  }
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "email": [
      "The email field is required."
    ]
  }
}
```

##### Unauthorized Error
```json
{
  "success": false,
  "message": "Invalid credentials"
}
```

##### Forbidden Error
```json
{
  "success": false,
  "message": "Account is deactivated. Please contact support."
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Login failed. Please try again."
}
```

### 3. Social Login
**POST** `/social-login`

Authenticate a user using social providers (Google, Facebook, Apple).

#### Request Body
```json
{
  "provider": "google",
  "social_id": "123456789",
  "email": "john.doe@example.com",
  "name": "John Doe",
  "device_name": "iPhone 12"
}
```

#### Validation Rules
- `provider`: Required, must be one of: google, facebook, apple
- `social_id`: Required, string
- `email`: Required, valid email format
- `name`: Required, string
- `device_name`: Required, string

#### Response
```json
{
  "success": true,
  "message": "Social login successful",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "email_verified_at": "2025-09-01T10:00:00.000000Z",
      "avatar": null,
      "roles": ["customer"],
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9...",
    "token_type": "Bearer",
    "expires_at": "2025-09-02T10:00:00.000000Z",
    "onboarding_completed": false
  }
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "provider": [
      "The selected provider is invalid."
    ]
  }
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Social login failed. Please try again."
}
```

### 4. Logout User
**POST** `/logout`

Revoke the current user's authentication token.

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Response
```json
{
  "success": true,
  "message": "Logout successful",
  "data": null
}
```

#### Error Responses
##### Server Error
```json
{
  "success": false,
  "message": "Logout failed. Please try again."
}
```

### 5. Get Current User
**GET** `/user`

Retrieve the authenticated user's information.

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Response
```json
{
  "success": true,
  "message": "Success",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john.doe@example.com",
      "email_verified_at": "2025-09-01T10:00:00.000000Z",
      "avatar": null,
      "roles": ["customer"],
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "onboarding_completed": false
  }
}
```

#### Error Responses
##### Server Error
```json
{
  "success": false,
  "message": "Failed to retrieve user data."
}
```

### 6. Forgot Password
**POST** `/forgot-password`

Send a password reset link to the user's email.

#### Request Body
```json
{
  "email": "john.doe@example.com"
}
```

#### Validation Rules
- `email`: Required, valid email format, must exist in the users table

#### Response
```json
{
  "success": true,
  "message": "Password reset link sent to your email",
  "data": null
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "email": [
      "The email does not exist."
    ]
  }
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Failed to send password reset link."
}
```

### 7. Reset Password
**POST** `/reset-password`

Reset the user's password using a reset token.

#### Request Body
```json
{
  "token": "reset_token_here",
  "email": "john.doe@example.com",
  "password": "newsecurepassword",
  "password_confirmation": "newsecurepassword"
}
```

#### Validation Rules
- `token`: Required
- `email`: Required, valid email format
- `password`: Required, string, minimum 8 characters, confirmed

#### Response
```json
{
  "success": true,
  "message": "Password reset successful",
  "data": null
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "token": [
      "The token is invalid."
    ]
  }
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Password reset failed."
}
```

### 8. Refresh Token
**POST** `/refresh-token`

Refresh the user's authentication token.

#### Request Headers
```
Authorization: Bearer {access_token}
```

#### Request Body
```json
{
  "device_name": "iPhone 12"
}
```

#### Validation Rules
- `device_name`: Required, string

#### Response
```json
{
  "success": true,
  "message": "Token refreshed successfully",
  "data": {
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9...",
    "token_type": "Bearer",
    "expires_at": "2025-09-02T10:00:00.000000Z"
  }
}
```

#### Error Responses
##### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "device_name": [
      "The device name field is required."
    ]
  }
}
```

##### Server Error
```json
{
  "success": false,
  "message": "Token refresh failed."
}
```

## Validation and Business Rules

1. **Registration**:
   - Users must accept terms and conditions
   - Email must be unique
   - Password must be at least 8 characters
   - New users are automatically assigned the "customer" role
   - Email is auto-verified for mobile app users

2. **Login**:
   - Users must provide valid credentials
   - Accounts can be deactivated (is_active flag)
   - Tokens are created using Laravel Passport

3. **Social Login**:
   - Supports Google, Facebook, and Apple providers
   - Links social accounts to existing users by email
   - Creates new users if email doesn't exist
   - Social users get a random password

4. **Password Reset**:
   - Uses Laravel's built-in password reset functionality
   - All existing tokens are revoked after password reset for security

5. **Token Management**:
   - Uses Laravel Passport for token creation and revocation
   - Tokens are device-specific
   - Refresh token functionality creates a new token and revokes the old one

6. **User Data**:
   - Onboarding completion is determined by the existence of a user profile
   - User roles are included in all responses
   - Avatar URLs are included when available

## Error Responses

### Validation Errors
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "field_name": [
      "Error message"
    ]
  }
}
```

### Authentication Errors
```json
{
  "success": false,
  "message": "Invalid credentials"
}
```

### Authorization Errors
```json
{
  "success": false,
  "message": "Account is deactivated. Please contact support."
}
```

### Server Errors
```json
{
  "success": false,
  "message": "Error message"
}
```

## Security Considerations

1. **Password Security**: Passwords are hashed using Laravel's Hash facade
2. **Token Management**: Uses Laravel Passport for secure OAuth2 token management
3. **Account Deactivation**: Checks user's is_active flag during login
4. **Social Login Security**: Links social accounts to existing users by email
5. **Password Reset Security**: Revokes all tokens after password reset
6. **Device-Specific Tokens**: Tokens are associated with device names for better tracking

## Supported Social Providers
- `google`: Google authentication
- `facebook`: Facebook authentication
- `apple`: Apple Sign-In

## User Roles
- `admin`: Administrative users
- `customer`: Regular users (default for new registrations)
- `coach`: Fitness coaches
- `nutritionist`: Nutrition experts