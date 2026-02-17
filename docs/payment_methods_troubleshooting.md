# Payment Methods Troubleshooting Guide

This document explains common issues with payment methods not appearing in the payment methods list and how to resolve them.

## Issue: Payment Methods List is Empty

### Symptoms
- The `/api/v1/profile/payment-methods` endpoint returns an empty array
- Cards added through the app don't appear in the payment methods list
- Success messages are shown but payment methods aren't visible

### Root Causes

1. **Timing Issues**: There may be a delay between when a payment method is added and when it's available in Stripe's system
2. **Payment Method Not Attached**: The payment method may not be properly attached to the user's account
3. **Incorrect Payment Method ID**: The payment method ID being used may not be valid or attached to the user

### Solutions

#### 1. Increase Delays in Flutter App
The Flutter app now includes increased delays to ensure Stripe has time to process payment methods:

```dart
// Increased delay to ensure the payment method is processed by Stripe
print('Waiting for payment method to be processed by Stripe...');
await Future.delayed(Duration(seconds: 2));

// Additional check if payment methods list is still empty
if (paymentMethods.isEmpty) {
  print('Warning: Payment methods list is still empty after refresh, waiting a bit more...');
  await Future.delayed(Duration(seconds: 2));
  await loadPaymentMethods();
}
```

#### 2. Enhanced Logging in Laravel Backend
The Laravel backend now includes detailed logging to help diagnose issues:

```php
\Log::info('Updating payment method for user ID: ' . $user->id);
\Log::info('Payment method ID: ' . $request->payment_method);

// Check if payment method exists and is attached to user
$paymentMethod = $user->findPaymentMethod($request->payment_method);
if (!$paymentMethod) {
    \Log::warning('Payment method not found for user. Attempting to add it.');
    // Try to add the payment method
    $user->addPaymentMethod($request->payment_method);
}
```

#### 3. Improved Error Handling
Both the Flutter app and Laravel backend now include better error handling and logging.

## Debugging Steps

### 1. Check Laravel Logs
Look in `storage/logs/laravel.log` for entries related to payment methods:

```bash
tail -f storage/logs/laravel.log | grep -i payment
```

### 2. Verify Payment Method Flow
Ensure you're following the correct flow:
1. Create setup intent
2. Present payment sheet
3. Wait for processing
4. Refresh payment methods list

### 3. Check Stripe Dashboard
Verify that payment methods are being created in the Stripe dashboard.

## Common Issues and Fixes

### Issue: Payment Method Not Attached to User
**Solution**: The Laravel backend now automatically attempts to attach a payment method if it's not found when updating.

### Issue: Timing Delays
**Solution**: The Flutter app now includes longer delays and retry logic.

### Issue: Empty Payment Methods List
**Solution**: The app now includes additional checks and logging to diagnose this issue.

## Best Practices

1. **Always verify payment methods are attached** before trying to use them
2. **Include adequate delays** when waiting for Stripe to process payment methods
3. **Add comprehensive logging** to help diagnose issues
4. **Handle errors gracefully** with appropriate user feedback