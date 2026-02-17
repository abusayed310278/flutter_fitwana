# Laravel Passport Integration Guide

## Overview
This document explains how to integrate Laravel Passport with the Fitwnata Flutter application. Laravel Passport provides OAuth2 server implementation for Laravel applications, allowing the Flutter app to authenticate users using OAuth2 tokens.

## Changes Made

### 1. Updated AuthResponse Model
The AuthResponse model was updated to handle OAuth2 token structure:

- Added `refreshToken` field to store refresh tokens
- Modified `fromJson` factory to handle both custom and OAuth2 response formats
- Added support for `expires_in` field from OAuth2 responses

### 2. Updated AuthService
The AuthService was modified to work with Laravel Passport:

- Created `_loginWithPassport` method to handle OAuth2 token requests
- Updated `register` method to first register user, then obtain OAuth2 tokens
- Modified `logout` method to revoke OAuth2 tokens
- Updated `refreshToken` method to use OAuth2 refresh token endpoint

### 3. Updated StorageService
The StorageService was updated to properly handle refresh tokens:

- Added proper refresh token storage and retrieval methods
- Updated `isLoggedIn` method to check for non-empty access tokens
- Modified `clearAuthData` to also clear refresh tokens

### 4. Updated ApiService
The ApiService was updated to work with OAuth2 tokens:

- Modified `_refreshToken` method to use OAuth2 refresh token endpoint
- Updated error handling to work with OAuth2 responses

### 5. Updated API Constants
Added OAuth2 endpoint constants:

- `oauthToken` - '/oauth/token'
- `oauthRevoke` - '/oauth/token/revoke'

## Configuration Required

### 1. Laravel Passport Setup
On the Laravel backend, you need to:

1. Install Laravel Passport:
   ```bash
   composer require laravel/passport
   ```

2. Run migrations:
   ```bash
   php artisan migrate
   ```

3. Install Passport:
   ```bash
   php artisan passport:install
   ```

4. Add `HasApiTokens` trait to User model:
   ```php
   use Laravel\Passport\HasApiTokens;
   
   class User extends Authenticatable
   {
       use HasApiTokens, HasFactory, Notifiable;
       // ...
   }
   ```

5. Configure Passport in `AuthServiceProvider`:
   ```php
   use Laravel\Passport\Passport;
   
   public function boot()
   {
       $this->registerPolicies();
       
       Passport::routes();
   }
   ```

6. Configure API guard in `config/auth.php`:
   ```php
   'api' => [
       'driver' => 'passport',
       'provider' => 'users',
   ],
   ```

### 2. Client Credentials
You need to create a Laravel Passport client for the Flutter app:

1. Create a password grant client:
   ```bash
   php artisan passport:client --password
   ```

2. Update the client credentials in the Flutter app:
   - Replace `'your-client-id'` with the actual client ID
   - Replace `'your-client-secret'` with the actual client secret

### 3. Environment Configuration
Add the following to your `.env` file:
```env
PASSPORT_PERSONAL_ACCESS_CLIENT_ID=your-client-id
PASSPORT_PERSONAL_ACCESS_CLIENT_SECRET=your-client-secret
```

## OAuth2 Flow Implementation

### 1. Login Flow
1. User submits login credentials
2. App sends request to `/oauth/token` with:
   - `grant_type`: 'password'
   - `client_id`: Your client ID
   - `client_secret`: Your client secret
   - `username`: User's email
   - `password`: User's password
   - `scope`: '*'
3. Laravel Passport returns access token, refresh token, and expiration
4. App makes separate request to `/api/user` to get user details
5. Tokens are stored in SharedPreferences

### 2. Registration Flow
1. User submits registration details
2. App registers user via `/api/register`
3. Upon successful registration, app immediately logs in user via OAuth2 flow
4. Tokens are stored in SharedPreferences

### 3. Token Refresh Flow
1. When API returns 401 Unauthorized
2. App attempts to refresh token via `/oauth/token` with:
   - `grant_type`: 'refresh_token'
   - `refresh_token`: Stored refresh token
   - `client_id`: Your client ID
   - `client_secret`: Your client secret
   - `scope`: '*'
3. If successful, new tokens are stored and original request is retried
4. If refresh fails, user is logged out

### 4. Logout Flow
1. App revokes tokens via `/oauth/token/revoke`
2. App calls `/api/logout` endpoint
3. All tokens are cleared from storage

## Security Considerations

1. **Token Storage**: Tokens are stored in SharedPreferences, which is secure for mobile apps
2. **HTTPS**: All API communication should use HTTPS in production
3. **Token Expiration**: Access tokens are short-lived, refresh tokens are long-lived
4. **Token Revocation**: Tokens are properly revoked on logout

## Testing

To test the OAuth2 integration:

1. Ensure Laravel Passport is properly configured on the backend
2. Create a password grant client
3. Update client credentials in the Flutter app
4. Test login, registration, and token refresh flows
5. Verify tokens are properly stored and used in API requests

## Troubleshooting

### Common Issues

1. **Invalid Client Credentials**
   - Verify client ID and secret are correct
   - Ensure password grant client exists

2. **Token Refresh Failures**
   - Check refresh token is properly stored
   - Verify client credentials are correct

3. **401 Unauthorized Errors**
   - Check access token is properly attached to requests
   - Verify token hasn't expired

### Debugging Tips

1. Enable logging in ApiService to see request/response details
2. Check Laravel logs for Passport-related errors
3. Use Postman to test OAuth2 endpoints independently

## Future Enhancements

1. **Biometric Authentication**: Integrate biometric authentication for token protection
2. **Token Encryption**: Encrypt tokens before storing in SharedPreferences
3. **Multi-device Support**: Implement device-specific tokens
4. **Social Login**: Extend OAuth2 integration to social providers

# Direct API Authentication (No OAuth2)

## Overview
This document explains how the Fitwnata Flutter application authenticates users using direct API calls rather than OAuth2. The app makes direct calls to the API endpoints which return access tokens directly.

## Changes Made

### 1. Updated AuthService
The AuthService was modified to use direct API calls instead of OAuth2:

- Removed `_loginWithPassport` method that was using OAuth2 flow
- Created `_loginDirect` method that calls the `/login` endpoint directly
- Updated `login` method to use the direct approach
- Removed OAuth2-specific code for token refresh and revocation
- Simplified token management to only handle access tokens

### 2. Updated ApiService
The ApiService was updated to work with direct token refresh:

- Removed OAuth2 token refresh logic
- Updated `_refreshToken` method to use the `/refresh-token` endpoint directly
- Simplified error handling

### 3. Updated StorageService
The StorageService was simplified to only handle access tokens:

- Removed refresh token storage and retrieval methods
- Kept only access token management

### 4. Updated API Constants
Removed OAuth2 endpoint constants:

- Removed `oauthToken` and `oauthRevoke` constants
- Kept only the standard API endpoints

## Authentication Flow

### 1. Login Flow
1. User submits login credentials
2. App sends request to `/api/v1/login` with:
   - `email`: User's email
   - `password`: User's password
   - `device_name`: Device identifier
3. API returns access token and user details
4. App stores access token in SharedPreferences
5. App navigates to dashboard

### 2. Registration Flow
1. User submits registration details
2. App registers user via `/api/register`
3. Upon successful registration, app immediately logs in user via direct login
4. Tokens are stored in SharedPreferences

### 3. Token Refresh Flow
1. When API returns 401 Unauthorized
2. App attempts to refresh token via `/api/refresh-token`
3. If successful, new token is stored and original request is retried
4. If refresh fails, user is logged out

### 4. Logout Flow
1. App calls `/api/logout` endpoint
2. All tokens are cleared from storage

## Security Considerations

1. **Token Storage**: Tokens are stored in SharedPreferences, which is secure for mobile apps
2. **HTTPS**: All API communication should use HTTPS in production
3. **Token Expiration**: Access tokens are short-lived
4. **Token Revocation**: Tokens are properly cleared on logout

## Testing

To test the direct authentication:

1. Ensure the backend API is properly configured
2. Test login, registration, and token refresh flows
3. Verify tokens are properly stored and used in API requests

## Troubleshooting

### Common Issues

1. **Invalid Credentials**
   - Verify email and password are correct
   - Check if account is activated

2. **Token Refresh Failures**
   - Check refresh token endpoint is working
   - Verify device name is provided

3. **401 Unauthorized Errors**
   - Check access token is properly attached to requests
   - Verify token hasn't expired

### Debugging Tips

1. Enable logging in ApiService to see request/response details
2. Check Laravel logs for authentication-related errors
3. Use Postman to test endpoints independently
