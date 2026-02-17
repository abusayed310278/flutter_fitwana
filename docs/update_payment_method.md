# Update Payment Method Functionality

This document explains how to use the update payment method functionality in the Fitwnata app.

## Overview

The update payment method feature allows users to change their default payment method for subscription billing. This functionality is implemented across multiple layers:

1. **Backend (Laravel)**: The API endpoint `POST /api/v1/subscription/update-payment` handles the server-side logic
2. **Service Layer (Flutter)**: The `SubscriptionService` and `ProfilePaymentService` provide methods to communicate with the backend
3. **Controller Layer (Flutter)**: The `SubscriptionController` and `PaymentController` manage the business logic
4. **UI Layer (Flutter)**: The payment methods screen provides the user interface

## Backend Implementation

The Laravel backend provides the following endpoint:

```
POST /api/v1/subscription/update-payment
```

### Request Body
```json
{
  "payment_method": "pm_123456789"
}
```

### Response
```json
{
  "success": true,
  "message": "Payment method updated successfully"
}
```

## Flutter Implementation

### 1. Service Layer

The `SubscriptionService` in `lib/features/subscription/services/subscription_service.dart` provides the `updatePaymentMethod` method:

```dart
Future<Map<String, dynamic>> updatePaymentMethod(String paymentMethodId) async {
  try {
    final response = await _apiService.post<Map<String, dynamic>>(
      ApiConstants.subscriptionUpdatePayment,
      data: {'payment_method': paymentMethodId},
      fromJson: (json) {
        if (json is Map<String, dynamic>) {
          return json;
        } else {
          return {'success': true, 'message': 'Payment method updated successfully'};
        }
      },
    );

    if (response.success) {
      return response.data ?? {'success': true, 'message': 'Payment method updated successfully'};
    } else {
      throw response.message;
    }
  } catch (e) {
    rethrow;
  }
}
```

### 2. Controller Layer

The `SubscriptionController` in `lib/features/subscription/controllers/subscription_controller.dart` provides a convenient method to update the payment method:

```dart
Future<bool> updatePaymentMethod(String paymentMethodId) async {
  try {
    isLoading.value = true;
    await _subscriptionService.updatePaymentMethod(paymentMethodId);
    
    Get.snackbar(
      'Success',
      'Payment method updated successfully',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    
    return true;
  } catch (e) {
    Get.snackbar(
      'Error',
      'Failed to update payment method: ${e.toString()}',
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return false;
  } finally {
    isLoading.value = false;
  }
}
```

### 3. UI Layer

The payment methods screen in `lib/features/profile/views/payment_methods_screen.dart` provides a button to update the payment method for subscription:

```dart
TextButton(
  onPressed: onUpdateForSubscription,
  child: const Text('Update Subscription'),
)
```

## Usage

To use the update payment method functionality:

1. Navigate to the Payment Methods screen
2. Select a payment method
3. Tap the "Update Subscription" button
4. The app will call the backend API to update the payment method
5. A success or error message will be displayed

## Additional Components

### Update Payment Screen

A dedicated screen `lib/features/subscription/views/update_payment_screen.dart` is also available for updating payment methods:

```dart
Get.to(() => UpdatePaymentScreen(paymentMethodId: selectedPaymentMethodId));
```

This screen provides a confirmation dialog before updating the payment method.