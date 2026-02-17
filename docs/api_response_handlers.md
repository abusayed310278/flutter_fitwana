# Fitwnata API Response Handlers Documentation

## Overview
This document describes the standardized API response handlers used in the Fitwnata backend to ensure consistent JSON responses across all endpoints.

## Response Structure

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

## Response Handler Methods

### success()
Return a successful JSON response.

**Parameters:**
- `data` (mixed, optional): Response data
- `message` (string): Success message (default: "Success")
- `statusCode` (int): HTTP status code (default: 200)

**Response Format:**
```json
{
  "success": true,
  "message": "Success message",
  "data": {...}
}
```

**Example Usage:**
```php
return $this->success($user, 'User retrieved successfully');
```

### error()
Return an error JSON response.

**Parameters:**
- `message` (string): Error message (default: "Error")
- `statusCode` (int): HTTP status code (default: 400)
- `errors` (mixed, optional): Error details

**Response Format:**
```json
{
  "success": false,
  "message": "Error message",
  "errors": {...}
}
```

**Example Usage:**
```php
return $this->error('Invalid credentials', 401);
```

### validationError()
Return a validation error response.

**Parameters:**
- `errors` (mixed): Validation errors
- `message` (string): Error message (default: "Validation failed")

**Response Format:**
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {...}
}
```

**Example Usage:**
```php
return $this->validationError($validator->errors(), 'Please check your input');
```

### unauthorized()
Return an unauthorized error response.

**Parameters:**
- `message` (string): Error message (default: "Unauthorized")

**Response Format:**
```json
{
  "success": false,
  "message": "Unauthorized"
}
```

**Example Usage:**
```php
return $this->unauthorized('Authentication required');
```

### forbidden()
Return a forbidden error response.

**Parameters:**
- `message` (string): Error message (default: "Forbidden")

**Response Format:**
```json
{
  "success": false,
  "message": "Forbidden"
}
```

**Example Usage:**
```php
return $this->forbidden('Access denied');
```

### notFound()
Return a not found error response.

**Parameters:**
- `message` (string): Error message (default: "Resource not found")

**Response Format:**
```json
{
  "success": false,
  "message": "Resource not found"
}
```

**Example Usage:**
```php
return $this->notFound('User not found');
```

### serverError()
Return a server error response.

**Parameters:**
- `message` (string): Error message (default: "Internal server error")

**Response Format:**
```json
{
  "success": false,
  "message": "Internal server error"
}
```

**Example Usage:**
```php
return $this->serverError('Something went wrong');
```

### paginatedSuccess()
Return a paginated success response.

**Parameters:**
- `data` (mixed): Paginated data
- `message` (string): Success message (default: "Success")

**Response Format:**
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

**Example Usage:**
```php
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
class ApiController extends Controller
{
    use ApiResponser;

    public function index()
    {
        $users = User::paginate(15);
        return $this->paginatedSuccess($users, 'Users retrieved successfully');
    }

    public function show($id)
    {
        $user = User::find($id);
        
        if (!$user) {
            return $this->notFound('User not found');
        }
        
        return $this->success($user, 'User retrieved successfully');
    }

    public function store(Request $request)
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