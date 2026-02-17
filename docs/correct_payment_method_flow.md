# Correct Payment Method Flow

This document explains the correct way to add and set a payment method as default in the Fitwnata app.

## Issue
You're trying to directly call the update payment method API with a Stripe test card, but this won't work because:
1. Stripe test cards need to go through the setup intent flow first
2. The payment method needs to be created and attached to the user's account before it can be set as default

## Correct Flow

### Step 1: Add a Payment Method (Using Setup Intent)
1. Call `POST /api/v1/profile/create-setup-intent` to create a setup intent
2. Use the returned `client_secret` to initialize and present a payment sheet
3. Enter the test card details in the payment sheet:
   - Card Number: 4242 4242 4242 4242
   - Expiry: Any future date
   - CVC: Any 3 digits
   - ZIP: Any 5 digits
4. Confirm the payment sheet
5. The payment method will be automatically created and attached to the user

### Step 2: Set Payment Method as Default
1. Call `GET /api/v1/profile/payment-methods` to get the list of attached payment methods
2. Find the ID of the payment method you want to set as default (it will start with "pm_")
3. Call `POST /api/v1/subscription/update-payment` with the payment method ID

## Common Mistakes

### ❌ Incorrect Approach
```bash
# This won't work because "4242424242424242" is not a payment method ID
POST /api/v1/subscription/update-payment
{
  "payment_method": "4242424242424242"
}
```

### ✅ Correct Approach
```bash
# First create and attach the payment method using setup intent flow
# Then get the actual payment method ID (e.g., "pm_123456789")
GET /api/v1/profile/payment-methods

# Then set it as default
POST /api/v1/subscription/update-payment
{
  "payment_method": "pm_123456789"
}
```

## Test Card Details
Use these test cards for testing:
- Visa: 4242 4242 4242 4242
- Visa (debit): 4000 0566 5566 5556
- Mastercard: 5555 5555 5555 4444
- Mastercard (debit): 5200 8282 8282 8210
- Mastercard (prepaid): 5105 1051 0510 5100

All test cards use:
- Expiry: Any future date
- CVC: Any 3 digits
- ZIP: Any 5 digits

## Troubleshooting

If you're still having issues:

1. Check the Laravel logs:
   ```bash
   tail -f storage/logs/laravel.log | grep -i payment
   ```

2. Verify the payment method ID format (should start with "pm_")

3. Make sure you're following the complete flow:
   - Create setup intent
   - Present payment sheet
   - Confirm payment sheet
   - Get payment methods list
   - Set as default