# Payment Method Flow Documentation

This document explains the correct flow for adding and updating payment methods in the Fitwnata app.

## Overview

There are two distinct operations related to payment methods:

1. **Adding a new payment method** - This creates a new payment method and attaches it to the user's account
2. **Updating the subscription payment method** - This sets an existing payment method as the default for subscription billing

## Adding a New Payment Method

To add a new payment method, the following flow must be used:

### 1. Create Setup Intent
The process begins by creating a setup intent on the backend:
```
POST /api/v1/profile/create-setup-intent
```

This endpoint creates a Stripe setup intent and returns:
- `client_secret` - Used to initialize the payment sheet
- `customer_id` - Stripe customer ID
- `setup_intent_id` - ID of the created setup intent

### 2. Initialize and Present Payment Sheet
Using the client secret from the setup intent, the Flutter app initializes and presents a payment sheet to collect payment method details.

### 3. Attach Payment Method to User
After the user enters their payment details and confirms, the payment method is automatically attached to the user's Stripe account.

### 4. Refresh Payment Methods List
The app refreshes the payment methods list to show the newly added payment method.

## Updating Subscription Payment Method

To set a payment method as default for subscription billing:

### 1. Select Existing Payment Method
Choose an existing payment method from the user's payment methods list.

### 2. Call Update Payment Method API
```
POST /api/v1/subscription/update-payment
Body: {
  "payment_method": "pm_123456789"
}
```

This endpoint:
- Sets the specified payment method as the user's default payment method
- Associates it with the user's subscription for future billing

### 3. Refresh Payment Methods List
The app refreshes the payment methods list to show the updated default payment method.

## Common Issues and Solutions

### Issue: Card is not added when calling update-payment API
**Cause**: The update-payment API only sets an existing payment method as default. It does not add new payment methods.

**Solution**: 
1. First add the payment method using the setup intent flow
2. Then call the update-payment API to set it as default

### Issue: Payment method doesn't appear in the list after adding
**Cause**: There might be a delay in Stripe's system or the payment methods list wasn't refreshed.

**Solution**:
1. Ensure `loadPaymentMethods()` is called after adding a payment method
2. Add a small delay before refreshing if needed

### Issue: Update payment method shows success but doesn't update the UI
**Cause**: The payment methods list wasn't refreshed after the API call.

**Solution**:
1. Always call `loadPaymentMethods()` after updating the payment method
2. Ensure the UI is updated to reflect the new default payment method

## Code Examples

### Adding a Payment Method (Correct Flow)
```dart
// In PaymentController
Future<bool> addPaymentMethod() async {
  // 1. Create setup intent
  // 2. Initialize payment sheet
  // 3. Present payment sheet
  // 4. Refresh payment methods
  await loadPaymentMethods();
}
```

### Updating Subscription Payment Method
```dart
// In PaymentController or SubscriptionController
Future<bool> updateSubscriptionPaymentMethod(String paymentMethodId) async {
  // 1. Call update payment method API
  final success = await _paymentService.updatePaymentMethod(paymentMethodId);
  
  // 2. Refresh payment methods to reflect changes
  if (success) {
    await loadPaymentMethods();
  }
  
  return success;
}
```

## Best Practices

1. **Always refresh payment methods** after adding or updating payment methods
2. **Validate payment method IDs** before sending to the API
3. **Handle errors gracefully** with appropriate user feedback
4. **Use logging** to debug payment method issues
5. **Follow the correct flow** - add payment methods first, then update subscription