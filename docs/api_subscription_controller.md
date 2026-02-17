# Subscription Controller API Documentation

## Overview
The SubscriptionController handles all subscription and billing functionality in the Fitwnata application. This includes retrieving available plans, managing user subscriptions, processing payments, and handling billing history.

## Base Path
```
/api/v1
```

## Authentication
All endpoints require Bearer token authentication.

## Data Models

### Plan
```json
{
  "id": 1,
  "name": "Basic Plan",
  "slug": "basic-plan",
  "description": "Perfect for beginners",
  "price": 9.99,
  "formatted_price": "$9.99/month",
  "interval": "month",
  "type": "basic",
  "features": [
    "Basic workout plans",
    "Limited meal plans",
    "Progress tracking",
    "Community support"
  ],
  "is_popular": false,
  "stripe_plan_id": "price_basic_monthly"
}
```

### Subscription
```json
{
  "id": 1,
  "user_id": 8,
  "plan_id": 1,
  "stripe_id": "sub_123456789",
  "status": "active",
  "trial_ends_at": null,
  "ends_at": null,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z"
}
```

### CurrentSubscription
```json
{
  "subscription": {
    "id": 1,
    "stripe_id": "sub_123456789",
    "status": "active",
    "trial_ends_at": null,
    "ends_at": null,
    "created_at": "2025-09-01T10:00:00.000000Z"
  },
  "plan": {
    "id": 1,
    "name": "Basic Plan",
    "price": 9.99,
    "interval": "month"
  },
  "status": "active",
  "has_subscription": true
}
```

### Invoice
```json
{
  "id": "in_123456789",
  "amount": 999,
  "currency": "usd",
  "status": "paid",
  "date": "2025-09-01T10:00:00.000000Z",
  "download_url": "https://pay.stripe.com/invoice/inv_123456789"
}
```

## API Endpoints

### 1. Get Available Plans
**GET** `/plans`

Get a list of all available subscription plans.

#### Response
```json
{
  "success": true,
  "message": "Plans retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Basic Plan",
      "slug": "basic-plan",
      "description": "Perfect for beginners",
      "price": 9.99,
      "formatted_price": "$9.99/month",
      "interval": "month",
      "type": "basic",
      "features": [
        "Basic workout plans",
        "Limited meal plans",
        "Progress tracking",
        "Community support"
      ],
      "is_popular": false,
      "stripe_plan_id": "price_basic_monthly"
    },
    {
      "id": 2,
      "name": "Premium Plan",
      "slug": "premium-plan",
      "description": "For serious fitness enthusiasts",
      "price": 19.99,
      "formatted_price": "$19.99/month",
      "interval": "month",
      "type": "premium",
      "features": [
        "Unlimited workout plans",
        "Premium meal plans & recipes",
        "Advanced progress tracking",
        "Coach consultations",
        "Priority support",
        "Advanced analytics"
      ],
      "is_popular": true,
      "stripe_plan_id": "price_premium_monthly"
    }
  ]
}
```

### 2. Get Current Subscription
**GET** `/subscription`

Get the authenticated user's current subscription details.

#### Response
```json
{
  "success": true,
  "message": "Current subscription retrieved",
  "data": {
    "subscription": {
      "id": 1,
      "stripe_id": "sub_123456789",
      "status": "active",
      "trial_ends_at": null,
      "ends_at": null,
      "created_at": "2025-09-01T10:00:00.000000Z"
    },
    "plan": {
      "id": 1,
      "name": "Basic Plan",
      "price": 9.99,
      "interval": "month"
    },
    "status": "active",
    "has_subscription": true
  }
}
```

#### No Subscription Response
```json
{
  "success": true,
  "message": "No active subscription",
  "data": {
    "subscription": null,
    "plan": null,
    "status": "inactive",
    "has_subscription": false
  }
}
```

### 3. Subscribe to a Plan
**POST** `/subscription/subscribe`

Create a new subscription for the authenticated user.

#### Request Body
```json
{
  "plan_id": 1,
  "payment_method": "pm_123456789"
}
```

#### Validation Rules
- `plan_id`: required, must exist in plans table
- `payment_method`: required, string

#### Response
```json
{
  "success": true,
  "message": "Subscription created successfully",
  "data": {
    "subscription": {
      "id": 1,
      "user_id": 8,
      "plan_id": 1,
      "stripe_id": "sub_123456789",
      "status": "active",
      "trial_ends_at": null,
      "ends_at": null,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "plan": {
      "id": 1,
      "name": "Basic Plan",
      "slug": "basic-plan",
      "description": "Perfect for beginners",
      "price": 9.99,
      "formatted_price": "$9.99/month",
      "interval": "month",
      "type": "basic",
      "features": [
        "Basic workout plans",
        "Limited meal plans",
        "Progress tracking",
        "Community support"
      ],
      "is_popular": false,
      "stripe_plan_id": "price_basic_monthly"
    },
    "stripe_subscription": {
      "id": "sub_123456789",
      "status": "active"
    }
  }
}
```

#### Free Plan Response
```json
{
  "success": true,
  "message": "Subscription created successfully",
  "data": {
    "subscription": {
      "id": 1,
      "user_id": 8,
      "plan_id": 3,
      "stripe_id": "free_66d4a4b0e5f8a",
      "status": "active",
      "trial_ends_at": null,
      "ends_at": null,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "plan": {
      "id": 3,
      "name": "Free Plan",
      "slug": "free-plan",
      "description": "Get started with basic features",
      "price": 0,
      "formatted_price": "Free",
      "interval": "month",
      "type": "free",
      "features": [
        "Basic workout plans",
        "Limited meal plans",
        "Progress tracking"
      ],
      "is_popular": false,
      "stripe_plan_id": null
    },
    "message": "Free plan activated successfully"
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "plan_id": [
      "The selected plan id is invalid."
    ]
  }
}
```

#### Already Subscribed Error Response
```json
{
  "success": false,
  "message": "You already have an active subscription"
}
```

#### Payment Confirmation Required Response
```json
{
  "success": false,
  "message": "Payment requires additional confirmation",
  "errors": {
    "payment_intent": {
      "id": "pi_123456789",
      "client_secret": "pi_123456789_secret_abcdef"
    }
  }
}
```

### 4. Cancel Subscription
**POST** `/subscription/cancel`

Cancel the authenticated user's current subscription.

#### Request Body
```json
{
  "cancel_immediately": false
}
```

#### Response
```json
{
  "success": true,
  "message": "Subscription will be canceled at the end of the billing period",
  "data": null
}
```

#### Immediate Cancellation Response
```json
{
  "success": true,
  "message": "Subscription canceled immediately",
  "data": null
}
```

#### No Subscription Error Response
```json
{
  "success": false,
  "message": "No active subscription found"
}
```

### 5. Resume Canceled Subscription
**POST** `/subscription/resume`

Resume a previously canceled subscription.

#### Response
```json
{
  "success": true,
  "message": "Subscription resumed successfully",
  "data": null
}
```

#### No Canceled Subscription Error Response
```json
{
  "success": false,
  "message": "No canceled subscription found"
}
```

### 6. Update Payment Method
**PUT** `/subscription/update-payment`

Update the authenticated user's default payment method.

#### Request Body
```json
{
  "payment_method": "pm_987654321"
}
```

#### Validation Rules
- `payment_method`: required, string

#### Response
```json
{
  "success": true,
  "message": "Payment method updated successfully",
  "data": null
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "payment_method": [
      "The payment method field is required."
    ]
  }
}
```

### 7. Get Billing History
**GET** `/subscription/billing-history`

Get the authenticated user's billing history (invoices).

#### Response
```json
{
  "success": true,
  "message": "Billing history retrieved",
  "data": [
    {
      "id": "in_123456789",
      "amount": 999,
      "currency": "usd",
      "status": "paid",
      "date": "2025-09-01T10:00:00.000000Z",
      "download_url": "https://pay.stripe.com/invoice/inv_123456789"
    },
    {
      "id": "in_987654321",
      "amount": 999,
      "currency": "usd",
      "status": "paid",
      "date": "2025-08-01T10:00:00.000000Z",
      "download_url": "https://pay.stripe.com/invoice/inv_987654321"
    }
  ]
}
```

### 8. Swap Subscription Plan
**POST** `/subscription/swap`

Change the authenticated user's subscription to a different plan.

#### Request Body
```json
{
  "plan_id": 2
}
```

#### Validation Rules
- `plan_id`: required, must exist in plans table

#### Response
```json
{
  "success": true,
  "message": "Plan changed successfully",
  "data": {
    "subscription": {
      "id": "sub_123456789",
      "stripe_id": "sub_123456789",
      "status": "active",
      "trial_ends_at": null,
      "ends_at": null,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    },
    "new_plan": {
      "id": 2,
      "name": "Premium Plan",
      "slug": "premium-plan",
      "description": "For serious fitness enthusiasts",
      "price": 19.99,
      "formatted_price": "$19.99/month",
      "interval": "month",
      "type": "premium",
      "features": [
        "Unlimited workout plans",
        "Premium meal plans & recipes",
        "Advanced progress tracking",
        "Coach consultations",
        "Priority support",
        "Advanced analytics"
      ],
      "is_popular": true,
      "stripe_plan_id": "price_premium_monthly"
    }
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "plan_id": [
      "The selected plan id is invalid."
    ]
  }
}
```

#### No Subscription Error Response
```json
{
  "success": false,
  "message": "No active subscription found"
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints require a valid Bearer token for authentication
2. **Subscription Management**: 
   - Users can only have one active subscription at a time
   - Free plans are handled differently from paid plans
   - Plan swapping is only allowed for active subscriptions
3. **Payment Processing**:
   - Payment methods are added to user accounts via Stripe
   - Incomplete payments require additional confirmation
   - Free plans don't require payment processing
4. **Subscription Status**:
   - Subscriptions can be active, canceled, or paused
   - Canceled subscriptions can be resumed if not expired
   - Immediate cancellation vs. end-of-period cancellation options
5. **Plan Features**:
   - Plans include feature lists for display in UI
   - Popular plans are highlighted
   - Free plans have different handling logic

## Error Responses

### Validation Error
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "field_name": [
      "Error message for the field"
    ]
  }
}
```

### Unauthorized Error
```json
{
  "success": false,
  "message": "Unauthorized"
}
```

### Server Error
```json
{
  "success": false,
  "message": "Failed to create subscription: Error details"
}
```

## Implementation Notes

1. **Plan Types**:
   - Free plans are identified by `isFree()` method
   - Paid plans require Stripe integration
   - Free plans don't expire (`ends_at` is null)

2. **Subscription Handling**:
   - Both Stripe subscriptions and local subscription records are maintained
   - Local records are updated to reflect Stripe subscription status
   - Free plans create local-only subscription records

3. **Payment Processing**:
   - Uses Laravel Cashier for Stripe integration
   - Handles incomplete payments that require additional confirmation
   - Supports updating default payment methods

4. **Billing History**:
   - Retrieves invoices from Stripe
   - Maps invoice data to consistent response format
   - Provides download URLs for invoice PDFs

5. **Plan Swapping**:
   - Changes subscription to a different plan tier
   - Maintains same subscription period
   - Updates local subscription record with new plan ID

6. **Cancellation Options**:
   - Supports immediate cancellation
   - Supports end-of-period cancellation (default)
   - Updates both Stripe and local subscription records

## Future Enhancements

1. **Advanced Plan Features**:
   - Add family plan options
   - Implement usage-based billing
   - Add enterprise plan support
   - Implement custom plan creation

2. **Enhanced Billing Features**:
   - Add coupon/discount code support
   - Implement promotional credits
   - Add tax calculation and display
   - Implement multi-currency support

3. **Subscription Management**:
   - Add subscription pause functionality
   - Implement subscription scheduling
   - Add subscription upgrade/downgrade previews
   - Implement subscription add-ons

4. **Payment Method Management**:
   - Add multiple payment method support
   - Implement payment method verification
   - Add payment method backup options
   - Implement payment method expiration handling

5. **Billing Notifications**:
   - Add upcoming payment reminders
   - Implement failed payment notifications
   - Add subscription renewal alerts
   - Implement invoice available notifications

6. **Analytics and Reporting**:
   - Add subscription analytics dashboard
   - Implement revenue reporting
   - Add churn rate tracking
   - Implement customer lifetime value calculations

7. **Referral and Loyalty Programs**:
   - Add referral program integration
   - Implement loyalty point system
   - Add subscription anniversary rewards
   - Implement long-term subscriber benefits

8. **Mobile-Specific Features**:
   - Add mobile payment options (Apple Pay, Google Pay)
   - Implement deep linking for billing actions
   - Add push notifications for billing events
   - Implement offline billing status caching