import 'package:fitwnata_app/features/shop/models/cart_model.dart';




/// -------------------------
/// USER MODEL (for reviews)
/// -------------------------
class ReviewUser {
  final int id;
  final String name;
  final String? email;
  final String? profilePhotoUrl;
  final String? status;

  ReviewUser({
    required this.id,
    required this.name,
    this.email,
    this.profilePhotoUrl,
    this.status,
  });

  factory ReviewUser.fromJson(Map<String, dynamic> json) {
    return ReviewUser(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString(),
      profilePhotoUrl: json['profile_photo_url']?.toString(),
      status: json['status']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'profile_photo_url': profilePhotoUrl,
    'status': status,
  };
}

/// -------------------------
/// REVIEW MODEL
/// -------------------------
class Review {
  final int id;
  final int productId;
  final int userId;
  final int rating;
  final String? title;
  final String? comment;
  final bool isVerified;
  final bool isApproved;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ReviewUser? user;

  Review({
    required this.id,
    required this.productId,
    required this.userId,
    required this.rating,
    this.title,
    this.comment,
    required this.isVerified,
    required this.isApproved,
    required this.createdAt,
    required this.updatedAt,
    this.user,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: int.tryParse(json['id'].toString()) ?? 0,
      productId: int.tryParse(json['product_id'].toString()) ?? 0,
      userId: int.tryParse(json['user_id'].toString()) ?? 0,
      rating: int.tryParse(json['rating'].toString()) ?? 0,
      title: json['title']?.toString(),
      comment: json['comment']?.toString(),
      isVerified: json['is_verified'] == true ||
          json['is_verified'] == 1 ||
          json['is_verified'] == "1",
      isApproved: json['is_approved'] == true ||
          json['is_approved'] == 1 ||
          json['is_approved'] == "1",
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
      user: json['user'] is Map<String, dynamic>
          ? ReviewUser.fromJson(json['user'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'product_id': productId,
    'user_id': userId,
    'rating': rating,
    'title': title,
    'comment': comment,
    'is_verified': isVerified,
    'is_approved': isApproved,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'user': user?.toJson(),
  };
}

/// -------------------------
/// CATEGORY MODEL
/// -------------------------
class Category {
  final int id;
  final String name;
  final String slug;
  final String description;
  final String? image;
  final int? parentId;
  final bool isActive;
  final String sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    this.image,
    this.parentId,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      image: json['image']?.toString(),
      parentId: json['parent_id'] != null
          ? int.tryParse(json['parent_id'].toString())
          : null,
      isActive: json['is_active'] == true ||
          json['is_active'] == 1 ||
          json['is_active'] == "1",
      sortOrder: json['sort_order']?.toString() ?? '0',
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'description': description,
    'image': image,
    'parent_id': parentId,
    'is_active': isActive,
    'sort_order': sortOrder,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}
/// -------------------------
/// PRODUCT SPECIFICATION MODEL
/// -------------------------
class ProductSpecification {
  final int id;
  final int productId;
  final String key;
  final String value;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductSpecification({
    required this.id,
    required this.productId,
    required this.key,
    required this.value,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductSpecification.fromJson(Map<String, dynamic> json) {
    return ProductSpecification(
      id: int.tryParse(json['id'].toString()) ?? 0,
      productId: int.tryParse(json['product_id'].toString()) ?? 0,
      key: json['key']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
      sortOrder: int.tryParse(json['sort_order'].toString()) ?? 0,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'product_id': productId,
    'key': key,
    'value': value,
    'sort_order': sortOrder,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}
/// -------------------------
/// PRODUCT MODEL
/// -------------------------
class Product {
  final int id;
  final String name;
  final String slug;
  final String description;
  final String shortDescription;
  final double price;
  final double? salePrice;
  final String sku;
  final int stockQuantity;
  final List<String> images;
  final String? featuredImage;
  final Map<String, dynamic>? specifications;
  final List<Review> reviews; // ✅ NEW FIELD
  final List<ProductSpecification> productSpecifications;
  final bool isFeatured;
  final bool isActive;
  final double? weight;
  final String? dimensions;
  final String? metaTitle;
  final String? metaDescription;
  final int categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.shortDescription,
    required this.price,
    this.salePrice,
    required this.sku,
    required this.stockQuantity,
    required this.images,
    this.featuredImage,
    this.specifications,
    required this.reviews, // ✅
    required this.productSpecifications,
    required this.isFeatured,
    required this.isActive,
    this.weight,
    this.dimensions,
    this.metaTitle,
    this.metaDescription,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // Images
    final List<String> imagesList = [];
    if (json['images'] != null) {
      if (json['images'] is List) {
        for (var img in json['images']) {
          imagesList.add(img.toString());
        }
      } else if (json['images'] is String) {
        imagesList.add(json['images']);
      }
    }

    // Specs
    Map<String, dynamic>? specs;
    if (json['specifications'] != null && json['specifications'] is Map) {
      specs = Map<String, dynamic>.from(json['specifications']);
    }

    // Product Specifications
    final List<ProductSpecification> productSpecs = [];
    if (json['product_specifications'] is List) {
      for (final item in json['product_specifications']) {
        if (item is Map<String, dynamic>) {
          productSpecs.add(ProductSpecification.fromJson(item));
        }
      }
    }
    // Reviews
    final List<Review> reviewList = [];
    if (json['reviews'] is List) {
      for (final r in json['reviews']) {
        if (r is Map<String, dynamic>) {
          reviewList.add(Review.fromJson(r));
        }
      }
    }
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      shortDescription: json['short_description']?.toString() ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      salePrice: json['sale_price'] != null
          ? double.tryParse(json['sale_price'].toString())
          : null,
      sku: json['sku']?.toString() ?? '',
      stockQuantity: int.tryParse(json['stock_quantity'].toString()) ?? 0,
      images: imagesList,
      featuredImage: json['featured_image']?.toString(),
      specifications: specs,
      productSpecifications: productSpecs,
      reviews: reviewList, // ✅

      isFeatured: json['is_featured'] == true ||
          json['is_featured'] == 1 ||
          json['is_featured'] == "1",
      isActive: json['is_active'] == true ||
          json['is_active'] == 1 ||
          json['is_active'] == "1",
      weight: json['weight'] != null
          ? double.tryParse(json['weight'].toString())
          : null,
      dimensions: json['dimensions']?.toString(),
      metaTitle: json['meta_title']?.toString(),
      metaDescription: json['meta_description']?.toString(),
      categoryId: int.tryParse(json['category_id'].toString()) ?? 0,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'description': description,
    'short_description': shortDescription,
    'price': price,
    'sale_price': salePrice,
    'sku': sku,
    'stock_quantity': stockQuantity,
    'images': images,
    'featured_image': featuredImage,
    'specifications': specifications,
    'product_specifications':
    productSpecifications.map((e) => e.toJson()).toList(),
    'reviews': reviews.map((e) => e.toJson()).toList(), // ✅
    'is_featured': isFeatured,
    'is_active': isActive,
    'weight': weight,
    'dimensions': dimensions,
    'meta_title': metaTitle,
    'meta_description': metaDescription,
    'category_id': categoryId,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  String? get mainImageUrl =>
      featuredImage?.isNotEmpty == true ? featuredImage : images.isNotEmpty ? images.first : null;

  bool get isOnSale => salePrice != null && salePrice! < price;

  double get currentPrice => isOnSale ? salePrice! : price;
}
/// -------------------------
/// PAGINATION MODEL
/// -------------------------
class Pagination {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;
  final int from;
  final int to;
  final bool hasMorePages;

  Pagination({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
    required this.from,
    required this.to,
    required this.hasMorePages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: int.tryParse(json['current_page'].toString()) ?? 1,
      lastPage: int.tryParse(json['last_page'].toString()) ?? 1,
      perPage: int.tryParse(json['per_page'].toString()) ?? 0,
      total: int.tryParse(json['total'].toString()) ?? 0,
      from: int.tryParse(json['from'].toString()) ?? 0,
      to: int.tryParse(json['to'].toString()) ?? 0,
      hasMorePages: json['has_more_pages'] == true ||
          json['has_more_pages'] == 1 ||
          json['has_more_pages'] == "1",
    );
  }

  Map<String, dynamic> toJson() => {
    'current_page': currentPage,
    'last_page': lastPage,
    'per_page': perPage,
    'total': total,
    'from': from,
    'to': to,
    'has_more_pages': hasMorePages,
  };
}
/// Paginated response for products
/// -------------------------
/// PAGINATED PRODUCTS MODEL
/// -------------------------
class PaginatedProducts {
  final List<Product> data;
  final Pagination pagination;

  PaginatedProducts({required this.data, required this.pagination});

  factory PaginatedProducts.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final paginationData = json['pagination'];

    final List<Product> products = [];

    if (rawData is List) {
      for (final item in rawData) {
        if (item is Map<String, dynamic>) {
          try {
            products.add(Product.fromJson(item));
          } catch (e, stack) {
            print('❌ Error parsing product: $e');
            print('❌ Product JSON: $item');
            print('❌ Stacktrace: $stack');
          }
        }
      }
    } else {
      print('⚠️ Unexpected data format in PaginatedProducts: $rawData');
    }

    final pagination = (paginationData is Map<String, dynamic>)
        ? Pagination.fromJson(paginationData)
        : Pagination(
      currentPage: 1,
      lastPage: 1,
      perPage: products.length,
      total: products.length,
      from: 1,
      to: products.length,
      hasMorePages: false,
    );

    return PaginatedProducts(data: products, pagination: pagination);
  }
}
/// -------------------------
/// Response model for add-to-cart API
/// -------------------------
class CartResponse {
  final bool success;
  final String message;
  final CartData data;

  CartResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: CartData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.toJson(),
  };
}

class CartData {
  final CartItem cartItem;
  final int cartCount;

  CartData({
    required this.cartItem,
    required this.cartCount,
  });

  factory CartData.fromJson(Map<String, dynamic> json) {
    // Use CartItem.fromApiJson from your CartItem class
    return CartData(
      cartItem: CartItem.fromApiJson(json['cart_item']),
      cartCount: json['cart_count'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'cart_item': cartItem.toJson(),
    'cart_count': cartCount,
  };
}

