/// Cart item model for shop cart functionality
class CartItem {
  final int? cartId;
  final int productId;
  final String name;
  final double price;
  final double? salePrice;
  final int quantity;
  final String? imageUrl;
  final String? sku;

  CartItem({
    this.cartId,
    required this.productId,
    required this.name,
    required this.price,
    required this.salePrice,
    required this.quantity,
    this.imageUrl,
    this.sku,
  });
  factory CartItem.fromApiJson(Map<String, dynamic> json) {
    final product = json['product'] ?? {};
    print("productNameIs${product["name"]}");

    return CartItem(
      cartId: json['id'] as int?,
      productId: int.tryParse(json['product_id']?.toString() ?? '0') ?? 0,
      name: product["name"],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      salePrice: double.tryParse(json['sale_price']?.toString() ?? '0') ?? 0.0,
      quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
      imageUrl: product['featured_image'] as String?,
      sku: product['sku'] as String?,
    );
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final product = json['product'] ?? {};
    return CartItem(
      cartId: json['cart_id'] as int?,
      productId: int.tryParse(product['id']?.toString() ?? '0') ?? 0,
      name: (product['name'] ?? '') as String,
      price: double.tryParse(product['price']?.toString() ?? '0') ?? 0.0,
      salePrice: double.tryParse(product['sale_price']?.toString() ?? '0') ?? 0.0,
      quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
      imageUrl: product['featured_image'] as String?,
      sku: product['sku'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cart_id': cartId,
      'product_id': productId,
      'name': name,
      'price': price,
      'sale_price': salePrice,
      'quantity': quantity,
      'image_url': imageUrl,
      'sku': sku,
    };
  }

  CartItem copyWith({
    int? cartId,
    int? productId,
    String? name,
    double? price,
    double? salePrice,
    int? quantity,
    String? imageUrl,
    String? sku,
  }) {
    return CartItem(
      cartId: cartId ?? this.cartId,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      salePrice: salePrice ?? this.salePrice,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl ?? this.imageUrl,
      sku: sku ?? this.sku,
    );
  }

  double get totalPrice => salePrice==0.0?price:salePrice! * quantity;
}

/// Cart model for shop cart functionality
class Cart {
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  Cart({
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    final List<CartItem> cartItems = [];
    if (json['items'] is List) {
      for (final item in json['items']) {
        if (item is Map<String, dynamic>) {
          cartItems.add(CartItem.fromJson(item));
        }
      }
    }

    return Cart(
      items: cartItems,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Cart copyWith({List<CartItem>? items}) {
    return Cart(
      items: items ?? this.items,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  double get subtotal => items.fold(0, (sum, item) => sum + item.totalPrice);
  double get shipping => subtotal > 50 ? 0.0 : 5.99;
  double get total => subtotal;
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
}
