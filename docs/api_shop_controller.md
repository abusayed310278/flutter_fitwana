# Shop Controller API Documentation

## Overview
The ShopController handles all e-commerce functionality in the Fitwnata application. This includes browsing products, managing categories, adding items to cart, and processing orders.

## Base Path
```
/api/v1/shop
```

## Authentication
All endpoints except product and category browsing require Bearer token authentication.

## Data Models

### Product
```json
{
  "id": 1,
  "name": "Fitness Tracker Watch",
  "slug": "fitness-tracker-watch",
  "description": "Advanced fitness tracker with heart rate monitoring",
  "short_description": "Track your fitness goals with precision",
  "price": 99.99,
  "sale_price": 79.99,
  "sku": "FTW-001",
  "stock_quantity": 50,
  "images": [
    "products/fitness-tracker-1.jpg",
    "products/fitness-tracker-2.jpg"
  ],
  "specifications": {
    "battery_life": "7 days",
    "water_resistance": "50m",
    "connectivity": "Bluetooth 5.0"
  },
  "is_featured": true,
  "is_active": true,
  "weight": 0.15,
  "dimensions": {
    "length": 4.5,
    "width": 3.8,
    "height": 1.2
  },
  "meta_title": "Fitness Tracker Watch - Fitwnata",
  "meta_description": "Advanced fitness tracker with heart rate monitoring and GPS",
  "category_id": 2,
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z",
  "category": {
    "id": 2,
    "name": "Wearables",
    "slug": "wearables",
    "description": "Fitness tracking devices and wearables",
    "image": "categories/wearables.jpg",
    "parent_id": null,
    "is_active": true,
    "sort_order": 2,
    "created_at": "2025-09-01T09:00:00.000000Z",
    "updated_at": "2025-09-01T09:00:00.000000Z"
  }
}
```

### ProductCategory
```json
{
  "id": 1,
  "name": "Supplements",
  "slug": "supplements",
  "description": "Nutritional supplements and vitamins",
  "image": "categories/supplements.jpg",
  "parent_id": null,
  "is_active": true,
  "sort_order": 1,
  "created_at": "2025-09-01T09:00:00.000000Z",
  "updated_at": "2025-09-01T09:00:00.000000Z"
}
```

### CartItem
```json
{
  "product": {
    "id": 1,
    "name": "Fitness Tracker Watch",
    "slug": "fitness-tracker-watch",
    "description": "Advanced fitness tracker with heart rate monitoring",
    "price": 99.99,
    "sale_price": 79.99,
    "sku": "FTW-001",
    "stock_quantity": 50,
    "images": [
      "products/fitness-tracker-1.jpg"
    ],
    "is_featured": true,
    "is_active": true,
    "category_id": 2,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z"
  },
  "quantity": 2,
  "price": 99.99,
  "subtotal": 199.98
}
```

### Order
```json
{
  "id": 1,
  "user_id": 8,
  "order_number": "ORD-1725184800",
  "total_amount": 199.98,
  "status": "pending",
  "shipping_address": {
    "street": "123 Fitness Street",
    "city": "Wellness City",
    "postal_code": "12345",
    "country": "Fitland"
  },
  "created_at": "2025-09-01T10:00:00.000000Z",
  "updated_at": "2025-09-01T10:00:00.000000Z",
  "items": [
    {
      "id": 1,
      "order_id": 1,
      "product_id": 1,
      "quantity": 2,
      "price": 99.99,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "product": {
        "id": 1,
        "name": "Fitness Tracker Watch",
        "slug": "fitness-tracker-watch",
        "description": "Advanced fitness tracker with heart rate monitoring",
        "price": 99.99,
        "sale_price": 79.99,
        "sku": "FTW-001",
        "stock_quantity": 48,
        "images": [
          "products/fitness-tracker-1.jpg"
        ],
        "is_featured": true,
        "is_active": true,
        "category_id": 2,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z"
      }
    }
  ]
}
```

## API Endpoints

### 1. Get All Products
**GET** `/shop/products`

Get a paginated list of all active products with optional filtering.

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| search | string | No | Search term to filter products by name |
| category_id | integer | No | Filter products by category ID |
| min_price | number | No | Minimum price filter |
| max_price | number | No | Maximum price filter |
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Products retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Fitness Tracker Watch",
      "slug": "fitness-tracker-watch",
      "description": "Advanced fitness tracker with heart rate monitoring",
      "short_description": "Track your fitness goals with precision",
      "price": 99.99,
      "sale_price": 79.99,
      "sku": "FTW-001",
      "stock_quantity": 50,
      "images": [
        "products/fitness-tracker-1.jpg",
        "products/fitness-tracker-2.jpg"
      ],
      "specifications": {
        "battery_life": "7 days",
        "water_resistance": "50m",
        "connectivity": "Bluetooth 5.0"
      },
      "is_featured": true,
      "is_active": true,
      "weight": 0.15,
      "dimensions": {
        "length": 4.5,
        "width": 3.8,
        "height": 1.2
      },
      "meta_title": "Fitness Tracker Watch - Fitwnata",
      "meta_description": "Advanced fitness tracker with heart rate monitoring and GPS",
      "category_id": 2,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "category": {
        "id": 2,
        "name": "Wearables",
        "slug": "wearables",
        "description": "Fitness tracking devices and wearables",
        "image": "categories/wearables.jpg",
        "parent_id": null,
        "is_active": true,
        "sort_order": 2,
        "created_at": "2025-09-01T09:00:00.000000Z",
        "updated_at": "2025-09-01T09:00:00.000000Z"
      }
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 3,
    "per_page": 12,
    "total": 30,
    "from": 1,
    "to": 12,
    "has_more_pages": true
  }
}
```

### 2. Get Product Details
**GET** `/shop/products/{product}`

Get detailed information about a specific product.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| product | integer | Product ID |

#### Response
```json
{
  "success": true,
  "message": "Product details retrieved",
  "data": {
    "id": 1,
    "name": "Fitness Tracker Watch",
    "slug": "fitness-tracker-watch",
    "description": "Advanced fitness tracker with heart rate monitoring",
    "short_description": "Track your fitness goals with precision",
    "price": 99.99,
    "sale_price": 79.99,
    "sku": "FTW-001",
    "stock_quantity": 50,
    "images": [
      "products/fitness-tracker-1.jpg",
      "products/fitness-tracker-2.jpg"
    ],
    "specifications": {
      "battery_life": "7 days",
      "water_resistance": "50m",
      "connectivity": "Bluetooth 5.0"
    },
    "is_featured": true,
    "is_active": true,
    "weight": 0.15,
    "dimensions": {
      "length": 4.5,
      "width": 3.8,
      "height": 1.2
    },
    "meta_title": "Fitness Tracker Watch - Fitwnata",
    "meta_description": "Advanced fitness tracker with heart rate monitoring and GPS",
    "category_id": 2,
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "category": {
      "id": 2,
      "name": "Wearables",
      "slug": "wearables",
      "description": "Fitness tracking devices and wearables",
      "image": "categories/wearables.jpg",
      "parent_id": null,
      "is_active": true,
      "sort_order": 2,
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    }
  }
}
```

### 3. Get All Categories
**GET** `/shop/categories`

Get a list of all product categories.

#### Response
```json
{
  "success": true,
  "message": "Categories retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Supplements",
      "slug": "supplements",
      "description": "Nutritional supplements and vitamins",
      "image": "categories/supplements.jpg",
      "parent_id": null,
      "is_active": true,
      "sort_order": 1,
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    },
    {
      "id": 2,
      "name": "Wearables",
      "slug": "wearables",
      "description": "Fitness tracking devices and wearables",
      "image": "categories/wearables.jpg",
      "parent_id": null,
      "is_active": true,
      "sort_order": 2,
      "created_at": "2025-09-01T09:00:00.000000Z",
      "updated_at": "2025-09-01T09:00:00.000000Z"
    }
  ]
}
```

### 4. Get Products by Category
**GET** `/shop/categories/{category}/products`

Get a paginated list of products in a specific category.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| category | integer | Category ID |

#### Response
```json
{
  "success": true,
  "message": "Products retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Fitness Tracker Watch",
      "slug": "fitness-tracker-watch",
      "description": "Advanced fitness tracker with heart rate monitoring",
      "short_description": "Track your fitness goals with precision",
      "price": 99.99,
      "sale_price": 79.99,
      "sku": "FTW-001",
      "stock_quantity": 50,
      "images": [
        "products/fitness-tracker-1.jpg"
      ],
      "specifications": {
        "battery_life": "7 days",
        "water_resistance": "50m",
        "connectivity": "Bluetooth 5.0"
      },
      "is_featured": true,
      "is_active": true,
      "weight": 0.15,
      "dimensions": {
        "length": 4.5,
        "width": 3.8,
        "height": 1.2
      },
      "meta_title": "Fitness Tracker Watch - Fitwnata",
      "meta_description": "Advanced fitness tracker with heart rate monitoring and GPS",
      "category_id": 2,
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z"
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 2,
    "per_page": 12,
    "total": 15,
    "from": 1,
    "to": 12,
    "has_more_pages": true
  }
}
```

### 5. Add Item to Cart
**POST** `/shop/cart/add`

Add a product to the user's shopping cart.

#### Request Body
```json
{
  "product_id": 1,
  "quantity": 2
}
```

#### Validation Rules
- `product_id`: required, must exist in products table
- `quantity`: required, integer, min: 1

#### Response
```json
{
  "success": true,
  "message": "Item added to cart successfully",
  "data": {
    "cart_item": {
      "product": {
        "id": 1,
        "name": "Fitness Tracker Watch",
        "slug": "fitness-tracker-watch",
        "description": "Advanced fitness tracker with heart rate monitoring",
        "price": 99.99,
        "sale_price": 79.99,
        "sku": "FTW-001",
        "stock_quantity": 50,
        "images": [
          "products/fitness-tracker-1.jpg"
        ],
        "is_featured": true,
        "is_active": true,
        "category_id": 2,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z"
      },
      "quantity": 2,
      "price": 99.99,
      "subtotal": 199.98
    },
    "cart_count": 3
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "product_id": [
      "The selected product id is invalid."
    ]
  }
}
```

#### Insufficient Stock Error Response
```json
{
  "success": false,
  "message": "Insufficient stock available"
}
```

### 6. Get Cart Contents
**GET** `/shop/cart`

Get the current contents of the user's shopping cart.

#### Response
```json
{
  "success": true,
  "message": "Cart retrieved successfully",
  "data": {
    "items": [
      {
        "product": {
          "id": 1,
          "name": "Fitness Tracker Watch",
          "slug": "fitness-tracker-watch",
          "description": "Advanced fitness tracker with heart rate monitoring",
          "price": 99.99,
          "sale_price": 79.99,
          "sku": "FTW-001",
          "stock_quantity": 50,
          "images": [
            "products/fitness-tracker-1.jpg"
          ],
          "is_featured": true,
          "is_active": true,
          "category_id": 2,
          "created_at": "2025-09-01T10:00:00.000000Z",
          "updated_at": "2025-09-01T10:00:00.000000Z"
        },
        "quantity": 2,
        "price": 99.99,
        "subtotal": 199.98
      }
    ],
    "total": 199.98,
    "count": 1
  }
}
```

### 7. Checkout
**POST** `/shop/checkout`

Process the checkout and create an order from the cart contents.

#### Request Body
```json
{
  "shipping_address": {
    "street": "123 Fitness Street",
    "city": "Wellness City",
    "postal_code": "12345",
    "country": "Fitland"
  }
}
```

#### Validation Rules
- `shipping_address`: required, array
- `shipping_address.street`: required, string
- `shipping_address.city`: required, string
- `shipping_address.postal_code`: required, string
- `shipping_address.country`: required, string

#### Response
```json
{
  "success": true,
  "message": "Order placed successfully",
  "data": {
    "id": 1,
    "user_id": 8,
    "order_number": "ORD-1725184800",
    "total_amount": 199.98,
    "status": "pending",
    "shipping_address": {
      "street": "123 Fitness Street",
      "city": "Wellness City",
      "postal_code": "12345",
      "country": "Fitland"
    },
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "items": [
      {
        "id": 1,
        "order_id": 1,
        "product_id": 1,
        "quantity": 2,
        "price": 99.99,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z",
        "product": {
          "id": 1,
          "name": "Fitness Tracker Watch",
          "slug": "fitness-tracker-watch",
          "description": "Advanced fitness tracker with heart rate monitoring",
          "price": 99.99,
          "sale_price": 79.99,
          "sku": "FTW-001",
          "stock_quantity": 48,
          "images": [
            "products/fitness-tracker-1.jpg"
          ],
          "is_featured": true,
          "is_active": true,
          "category_id": 2,
          "created_at": "2025-09-01T10:00:00.000000Z",
          "updated_at": "2025-09-01T10:00:00.000000Z"
        }
      }
    ]
  }
}
```

#### Validation Error Response
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "shipping_address.street": [
      "The shipping address.street field is required."
    ]
  }
}
```

#### Empty Cart Error Response
```json
{
  "success": false,
  "message": "Cart is empty"
}
```

### 8. Get User Orders
**GET** `/shop/orders`

Get a paginated list of the authenticated user's orders.

#### Query Parameters
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| page | integer | No | Page number for pagination (default: 1) |

#### Response
```json
{
  "success": true,
  "message": "Orders retrieved successfully",
  "data": [
    {
      "id": 1,
      "user_id": 8,
      "order_number": "ORD-1725184800",
      "total_amount": 199.98,
      "status": "pending",
      "shipping_address": {
        "street": "123 Fitness Street",
        "city": "Wellness City",
        "postal_code": "12345",
        "country": "Fitland"
      },
      "created_at": "2025-09-01T10:00:00.000000Z",
      "updated_at": "2025-09-01T10:00:00.000000Z",
      "items": [
        {
          "id": 1,
          "order_id": 1,
          "product_id": 1,
          "quantity": 2,
          "price": 99.99,
          "created_at": "2025-09-01T10:00:00.000000Z",
          "updated_at": "2025-09-01T10:00:00.000000Z",
          "product": {
            "id": 1,
            "name": "Fitness Tracker Watch",
            "slug": "fitness-tracker-watch",
            "description": "Advanced fitness tracker with heart rate monitoring",
            "price": 99.99,
            "sale_price": 79.99,
            "sku": "FTW-001",
            "stock_quantity": 48,
            "images": [
              "products/fitness-tracker-1.jpg"
            ],
            "is_featured": true,
            "is_active": true,
            "category_id": 2,
            "created_at": "2025-09-01T10:00:00.000000Z",
            "updated_at": "2025-09-01T10:00:00.000000Z"
          }
        }
      ]
    }
  ],
  "pagination": {
    "current_page": 1,
    "last_page": 1,
    "per_page": 10,
    "total": 1,
    "from": 1,
    "to": 1,
    "has_more_pages": false
  }
}
```

### 9. Get Order Details
**GET** `/shop/orders/{order}`

Get detailed information about a specific order.

#### Path Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| order | integer | Order ID |

#### Response
```json
{
  "success": true,
  "message": "Order details retrieved",
  "data": {
    "id": 1,
    "user_id": 8,
    "order_number": "ORD-1725184800",
    "total_amount": 199.98,
    "status": "pending",
    "shipping_address": {
      "street": "123 Fitness Street",
      "city": "Wellness City",
      "postal_code": "12345",
      "country": "Fitland"
    },
    "created_at": "2025-09-01T10:00:00.000000Z",
    "updated_at": "2025-09-01T10:00:00.000000Z",
    "items": [
      {
        "id": 1,
        "order_id": 1,
        "product_id": 1,
        "quantity": 2,
        "price": 99.99,
        "created_at": "2025-09-01T10:00:00.000000Z",
        "updated_at": "2025-09-01T10:00:00.000000Z",
        "product": {
          "id": 1,
          "name": "Fitness Tracker Watch",
          "slug": "fitness-tracker-watch",
          "description": "Advanced fitness tracker with heart rate monitoring",
          "price": 99.99,
          "sale_price": 79.99,
          "sku": "FTW-001",
          "stock_quantity": 48,
          "images": [
            "products/fitness-tracker-1.jpg"
          ],
          "is_featured": true,
          "is_active": true,
          "category_id": 2,
          "created_at": "2025-09-01T10:00:00.000000Z",
          "updated_at": "2025-09-01T10:00:00.000000Z"
        }
      }
    ]
  }
}
```

#### Forbidden Error Response
```json
{
  "success": false,
  "message": "You can only view your own orders"
}
```

## Validation and Business Rules

1. **Authentication Required**: All endpoints except product and category browsing require a valid Bearer token for authentication
2. **Stock Management**: Products can only be added to cart if sufficient stock is available
3. **Order Ownership**: Users can only view their own orders
4. **Cart Management**: Cart is session-based in the current implementation
5. **Product Filtering**: Products can be filtered by search term, category, and price range
6. **Pagination**: Product and order listings use pagination (12 products per page, 10 orders per page)
7. **Stock Updates**: Product stock is automatically decremented when orders are placed
8. **Order Number Generation**: Order numbers are generated using a timestamp prefix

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

### Forbidden Error
```json
{
  "success": false,
  "message": "You can only view your own orders"
}
```

### Not Found Error
```json
{
  "success": false,
  "message": "Resource not found"
}
```

## Implementation Notes

1. **Cart System**:
   - Currently uses session-based storage
   - In production, consider implementing database-based carts for persistence
   - Cart items include product information, quantity, and calculated subtotals

2. **Product Filtering**:
   - Supports search by product name
   - Filtering by category ID
   - Price range filtering with min_price and max_price parameters
   - Only active products with stock > 0 are returned

3. **Order Processing**:
   - Orders are created with a unique order number
   - Shipping address is stored as JSON
   - Order items are created for each product in the cart
   - Product stock is automatically decremented upon order creation
   - Cart is cleared after successful checkout

4. **Data Relationships**:
   - Products belong to categories
   - Orders contain multiple order items
   - Order items reference products
   - Users have multiple orders

5. **Security Considerations**:
   - Users can only access their own orders
   - Product stock validation prevents overselling
   - Input validation prevents malicious data

## Future Enhancements

1. **Advanced Cart Features**:
   - Implement persistent database carts
   - Add cart item removal and quantity updates
   - Add cart item notes or customization options
   - Implement cart expiration

2. **Enhanced Product Features**:
   - Add product reviews and ratings
   - Implement product variants (sizes, colors)
   - Add related product recommendations
   - Implement inventory tracking at variant level

3. **Order Management**:
   - Add order status tracking (shipped, delivered, etc.)
   - Implement order cancellation functionality
   - Add order history and return management
   - Implement order notifications

4. **Payment Integration**:
   - Add support for multiple payment gateways
   - Implement payment status tracking
   - Add payment method storage for future purchases
   - Implement subscription billing for recurring orders

5. **Shipping and Tax**:
   - Add shipping method selection
   - Implement tax calculation based on location
   - Add shipping cost calculation
   - Implement address validation

6. **Discounts and Promotions**:
   - Add coupon code functionality
   - Implement bulk discount rules
   - Add loyalty program integration
   - Implement seasonal promotions

7. **Search and Filtering**:
   - Add advanced product search with faceted filtering
   - Implement product sorting options
   - Add product comparison functionality
   - Implement search suggestions

8. **Wishlist Functionality**:
   - Add user wishlists
   - Implement wishlist sharing
   - Add wishlist notifications for price drops
   - Implement wishlist to cart conversion

9. **Analytics and Reporting**:
   - Add sales analytics dashboard
   - Implement product performance tracking
   - Add customer purchase history analysis
   - Implement inventory forecasting

10. **Mobile Optimization**:
    - Add mobile-specific checkout flow
    - Implement one-click purchasing
    - Add mobile payment options (Apple Pay, Google Pay)
    - Implement progressive web app features