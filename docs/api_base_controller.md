# Base API Controller Documentation

## Overview
The BaseApiController is a foundational controller that provides standardized response methods for all API endpoints in the Fitwnata application. It extends Laravel's base Controller class and includes methods for consistent JSON responses across all API endpoints.

## Class Definition
```php
class BaseApiController extends Controller
```

## Response Structure

### Success Response Format
All successful API responses follow this standardized format:
```json
{
  "success": true,
  "message": "Success message",
  "data": {...}
}
```

### Error Response Format
All error API responses follow this standardized format:
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

### Pagination Response Format
Paginated responses include additional pagination metadata:
```json
{
  "success": true,
  "message": "Success message",
  "data": [...],
  "pagination": {
    "current_page": 1,
    "last_page": 10,
    "per_page": 15,
    "total": 150,
    "from": 1,
    "to": 15,
    "has_more_pages": true
  }
}
```

## Methods

### success()
Return a successful JSON response.

#### Signature
```php
protected function success($data = null, string $message = 'Success', int $statusCode = Response::HTTP_OK): JsonResponse
```

#### Parameters
- `data` (mixed, optional): Response data to include in the response
- `message` (string): Success message (default: "Success")
- `statusCode` (int): HTTP status code (default: 200)

#### Response Format
```json
{
  "success": true,
  "message": "Success message",
  "data": {...}
}
```

#### Example Usage
```php
return $this->success($user, 'User retrieved successfully');
return $this->success($user, 'User created successfully', 201);
```

### error()
Return an error JSON response.

#### Signature
```php
protected function error(string $message = 'Error', int $statusCode = Response::HTTP_BAD_REQUEST, $errors = null): JsonResponse
```

#### Parameters
- `message` (string): Error message (default: "Error")
- `statusCode` (int): HTTP status code (default: 400)
- `errors` (mixed, optional): Error details

#### Response Format
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

#### Example Usage
```php
return $this->error('Invalid credentials', 401);
return $this->error('Validation failed', 422, $validator->errors());
```

### validationError()
Return a validation error response.

#### Signature
```php
protected function validationError($errors, string $message = 'Validation failed'): JsonResponse
```

#### Parameters
- `errors` (mixed): Validation errors
- `message` (string): Error message (default: "Validation failed")

#### Response Format
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {...}
}
```

#### Example Usage
```php
return $this->validationError($validator->errors());
return $this->validationError($validator->errors(), 'Please check your input');
```

### unauthorized()
Return an unauthorized error response.

#### Signature
```php
protected function unauthorized(string $message = 'Unauthorized'): JsonResponse
```

#### Parameters
- `message` (string): Error message (default: "Unauthorized")

#### Response Format
```json
{
  "success": false,
  "message": "Unauthorized"
}
```

#### Example Usage
```php
return $this->unauthorized();
return $this->unauthorized('Authentication required');
```

### forbidden()
Return a forbidden error response.

#### Signature
```php
protected function forbidden(string $message = 'Forbidden'): JsonResponse
```

#### Parameters
- `message` (string): Error message (default: "Forbidden")

#### Response Format
```json
{
  "success": false,
  "message": "Forbidden"
}
```

#### Example Usage
```php
return $this->forbidden();
return $this->forbidden('Access denied');
```

### notFound()
Return a not found error response.

#### Signature
```php
protected function notFound(string $message = 'Resource not found'): JsonResponse
```

#### Parameters
- `message` (string): Error message (default: "Resource not found")

#### Response Format
```json
{
  "success": false,
  "message": "Resource not found"
}
```

#### Example Usage
```php
return $this->notFound();
return $this->notFound('User not found');
```

### serverError()
Return a server error response.

#### Signature
```php
protected function serverError(string $message = 'Internal server error'): JsonResponse
```

#### Parameters
- `message` (string): Error message (default: "Internal server error")

#### Response Format
```json
{
  "success": false,
  "message": "Internal server error"
}
```

#### Example Usage
```php
return $this->serverError();
return $this->serverError('Something went wrong');
```

### paginatedSuccess()
Return a paginated success response.

#### Signature
```php
protected function paginatedSuccess($data, string $message = 'Success'): JsonResponse
```

#### Parameters
- `data` (mixed): Paginated data (typically a Laravel Paginator instance)
- `message` (string): Success message (default: "Success")

#### Response Format
```json
{
  "success": true,
  "message": "Success message",
  "data": [...],
  "pagination": {
    "current_page": 1,
    "last_page": 10,
    "per_page": 15,
    "total": 150,
    "from": 1,
    "to": 15,
    "has_more_pages": true
  }
}
```

#### Example Usage
```php
$users = User::paginate(15);
return $this->paginatedSuccess($users, 'Users retrieved successfully');
```

## HTTP Status Codes

| Code | Method | Description |
|------|--------|-------------|
| 200 | success() | OK - Successful request |
| 201 | success() | Created - Resource created |
| 400 | error() | Bad Request - Invalid request |
| 401 | unauthorized() | Unauthorized - Authentication required |
| 403 | forbidden() | Forbidden - Access denied |
| 404 | notFound() | Not Found - Resource not found |
| 422 | validationError() | Unprocessable Entity - Validation failed |
| 500 | serverError() | Internal Server Error - Server error |

## Implementation Example

```php
<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Api\BaseApiController;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Validator;

class UserController extends BaseApiController
{
    public function index(): JsonResponse
    {
        $users = User::paginate(15);
        return $this->paginatedSuccess($users, 'Users retrieved successfully');
    }

    public function show($id): JsonResponse
    {
        $user = User::find($id);
        
        if (!$user) {
            return $this->notFound('User not found');
        }
        
        return $this->success($user, 'User retrieved successfully');
    }

    public function store(Request $request): JsonResponse
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
        ]);

        if ($validator->fails()) {
            return $this->validationError($validator->errors());
        }

        $user = User::create($request->all());
        return $this->success($user, 'User created successfully', 201);
    }
}
```

## Integration with Frontend

The standardized response format ensures consistent handling in the Flutter app:

```dart
// Success response handling
if (response.data['success']) {
  // Handle success
  final data = response.data['data'];
  final message = response.data['message'];
} else {
  // Handle error
  final message = response.data['message'];
  final errors = response.data['errors'];
}
```

This documentation ensures that both backend and frontend developers understand the consistent API response patterns used throughout the Fitwnata application.