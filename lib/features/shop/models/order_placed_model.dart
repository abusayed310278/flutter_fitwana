import 'dart:convert';
/// success : true
/// message : "Order placed and payment successful"
/// data : {"user_id":41,"order_number":"ORD-1759084253","total_amount":269.97,"status":"confirmed","shipping_address":{"street":"5b","city":"Lahore","postal_code":"12345","country":"pk"},"updated_at":"2025-09-28T18:30:53.000000Z","created_at":"2025-09-28T18:30:53.000000Z","id":7,"items":[{"id":8,"order_id":7,"product_id":2,"quantity":3,"price":89.99,"created_at":"2025-09-28T18:30:53.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":89.99,"sale_price":69.99,"sku":"WEL002","stock_quantity":8,"images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":1,"created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product_specifications":[]}}]}

OrderPlacedModel orderPlacedModelFromJson(String str) => OrderPlacedModel.fromJson(json.decode(str));
String orderPlacedModelToJson(OrderPlacedModel data) => json.encode(data.toJson());
class OrderPlacedModel {
  OrderPlacedModel({
      this.success, 
      this.message, 
      this.data,});

  OrderPlacedModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? OrderPlacedData.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  OrderPlacedData? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

/// user_id : 41
/// order_number : "ORD-1759084253"
/// total_amount : 269.97
/// status : "confirmed"
/// shipping_address : {"street":"5b","city":"Lahore","postal_code":"12345","country":"pk"}
/// updated_at : "2025-09-28T18:30:53.000000Z"
/// created_at : "2025-09-28T18:30:53.000000Z"
/// id : 7
/// items : [{"id":8,"order_id":7,"product_id":2,"quantity":3,"price":89.99,"created_at":"2025-09-28T18:30:53.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":89.99,"sale_price":69.99,"sku":"WEL002","stock_quantity":8,"images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":1,"created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product_specifications":[]}}]

OrderPlacedData dataFromJson(String str) => OrderPlacedData.fromJson(json.decode(str));
String dataToJson(OrderPlacedData data) => json.encode(data.toJson());
class OrderPlacedData {
  OrderPlacedData({
      this.userId, 
      this.orderNumber, 
      this.totalAmount, 
      this.status, 
      this.shippingAddress, 
      this.updatedAt, 
      this.createdAt, 
      this.id, 
      this.items,});

  OrderPlacedData.fromJson(dynamic json) {
    userId = json['user_id'];
    orderNumber = json['order_number'];
    totalAmount = json['total_amount'];
    status = json['status'];

    // 🔹 Fix here
    if (json['shipping_address'] != null) {
      if (json['shipping_address'] is String) {
        try {
          final parsed = jsonDecode(json['shipping_address']);
          shippingAddress = ShippingAddress.fromJson(parsed);
        } catch (_) {
          shippingAddress = null;
        }
      } else if (json['shipping_address'] is Map<String, dynamic>) {
        shippingAddress = ShippingAddress.fromJson(json['shipping_address']);
      }
    }

    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];

    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(Items.fromJson(v));
      });
    }
  }

  dynamic userId;
  String? orderNumber;
  dynamic totalAmount;
  String? status;
  ShippingAddress? shippingAddress;
  String? updatedAt;
  String? createdAt;
  dynamic id;
  List<Items>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['user_id'] = userId;
    map['order_number'] = orderNumber;
    map['total_amount'] = totalAmount;
    map['status'] = status;
    if (shippingAddress != null) {
      map['shipping_address'] = shippingAddress?.toJson();
    }
    map['updated_at'] = updatedAt;
    map['created_at'] = createdAt;
    map['id'] = id;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 8
/// order_id : 7
/// product_id : 2
/// quantity : 3
/// price : 89.99
/// created_at : "2025-09-28T18:30:53.000000Z"
/// updated_at : "2025-09-28T18:30:53.000000Z"
/// product : {"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":89.99,"sale_price":69.99,"sku":"WEL002","stock_quantity":8,"images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":1,"created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product_specifications":[]}

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());
class Items {
  Items({
      this.id, 
      this.orderId, 
      this.productId, 
      this.quantity, 
      this.price, 
      this.createdAt, 
      this.updatedAt, 
      this.product,});

  Items.fromJson(dynamic json) {
    id = json['id'];
    orderId = json['order_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    price = json['price'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    product = json['product'] != null ? Product.fromJson(json['product']) : null;
  }
  dynamic id;
  dynamic orderId;
  dynamic productId;
  dynamic quantity;
  dynamic price;
  String? createdAt;
  String? updatedAt;
  Product? product;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['order_id'] = orderId;
    map['product_id'] = productId;
    map['quantity'] = quantity;
    map['price'] = price;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (product != null) {
      map['product'] = product?.toJson();
    }
    return map;
  }

}

/// id : 2
/// name : "Essential Oil Diffuser"
/// slug : "essential-oil-diffuser"
/// description : "Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief."
/// short_description : "Ultrasonic aromatherapy diffuser with LED lights"
/// price : 89.99
/// sale_price : 69.99
/// sku : "WEL002"
/// stock_quantity : 8
/// images : null
/// featured_image : "http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg"
/// specifications : []
/// is_featured : false
/// is_active : true
/// weight : null
/// dimensions : null
/// meta_title : null
/// meta_description : null
/// category_id : 1
/// created_at : "2025-09-07T06:31:01.000000Z"
/// updated_at : "2025-09-28T18:30:53.000000Z"
/// product_specifications : []

Product productFromJson(String str) => Product.fromJson(json.decode(str));
String productToJson(Product data) => json.encode(data.toJson());
class Product {
  Product({
      this.id, 
      this.name, 
      this.slug, 
      this.description, 
      this.shortDescription, 
      this.price, 
      this.salePrice, 
      this.sku, 
      this.stockQuantity, 
      this.images, 
      this.featuredImage, 
      this.isFeatured,
      this.isActive, 
      this.weight, 
      this.dimensions, 
      this.metaTitle, 
      this.metaDescription, 
      this.categoryId, 
      this.createdAt, 
      this.updatedAt, 
      });

  Product.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    description = json['description'];
    shortDescription = json['short_description'];
    price = json['price'];
    salePrice = json['sale_price'];
    sku = json['sku'];
    stockQuantity = json['stock_quantity'];
    images = json['images'];
    featuredImage = json['featured_image'];

    isFeatured = json['is_featured'];
    isActive = json['is_active'];
    weight = json['weight'];
    dimensions = json['dimensions'];
    metaTitle = json['meta_title'];
    metaDescription = json['meta_description'];
    categoryId = json['category_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];

  }
  dynamic id;
  String? name;
  String? slug;
  String? description;
  String? shortDescription;
  dynamic price;
  dynamic salePrice;
  String? sku;
  dynamic stockQuantity;
  dynamic images;
  String? featuredImage;
  bool? isFeatured;
  bool? isActive;
  dynamic weight;
  dynamic dimensions;
  dynamic metaTitle;
  dynamic metaDescription;
  dynamic categoryId;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['slug'] = slug;
    map['description'] = description;
    map['short_description'] = shortDescription;
    map['price'] = price;
    map['sale_price'] = salePrice;
    map['sku'] = sku;
    map['stock_quantity'] = stockQuantity;
    map['images'] = images;
    map['featured_image'] = featuredImage;
    map['is_featured'] = isFeatured;
    map['is_active'] = isActive;
    map['weight'] = weight;
    map['dimensions'] = dimensions;
    map['meta_title'] = metaTitle;
    map['meta_description'] = metaDescription;
    map['category_id'] = categoryId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

/// street : "5b"
/// city : "Lahore"
/// postal_code : "12345"
/// country : "pk"

ShippingAddress shippingAddressFromJson(String str) => ShippingAddress.fromJson(json.decode(str));
String shippingAddressToJson(ShippingAddress data) => json.encode(data.toJson());
class ShippingAddress {
  ShippingAddress({
      this.street, 
      this.city, 
      this.postalCode, 
      this.country,});

  ShippingAddress.fromJson(dynamic json) {
    street = json['street'];
    city = json['city'];
    postalCode = json['postal_code'];
    country = json['country'];
  }
  String? street;
  String? city;
  String? postalCode;
  String? country;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['street'] = street;
    map['city'] = city;
    map['postal_code'] = postalCode;
    map['country'] = country;
    return map;
  }

}