import 'dart:convert';
/// success : true
/// message : "Orders retrieved successfully"
/// data : [{"id":15,"user_id":"41","order_number":"ORD-1759126403","total_amount":39.99,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"123456\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T06:13:23.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","items":[{"id":16,"order_id":"15","product_id":"3","quantity":"1","price":"39.99","created_at":"2025-09-29T06:13:23.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product":{"id":3,"name":"Resistance Band Set","slug":"resistance-band-set","description":"Complete set of 5 resistance bands with varying resistance levels. Includes door anchor, handles, and ankle straps for full-body workouts.","short_description":"Complete resistance band set for full-body workouts","price":"39.99","sale_price":null,"sku":"FIT001","stock_quantity":"48","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":true,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"2","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product_specifications":[]}}]},{"id":14,"user_id":"41","order_number":"ORD-1759126097","total_amount":39.99,"status":"confirmed","shipping_address":"{\"street\":\"hshs\",\"city\":\"jsuvs\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T06:08:17.000000Z","updated_at":"2025-09-29T06:08:17.000000Z","items":[{"id":15,"order_id":"14","product_id":"3","quantity":"1","price":"39.99","created_at":"2025-09-29T06:08:17.000000Z","updated_at":"2025-09-29T06:08:17.000000Z","product":{"id":3,"name":"Resistance Band Set","slug":"resistance-band-set","description":"Complete set of 5 resistance bands with varying resistance levels. Includes door anchor, handles, and ankle straps for full-body workouts.","short_description":"Complete resistance band set for full-body workouts","price":"39.99","sale_price":null,"sku":"FIT001","stock_quantity":"48","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":true,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"2","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product_specifications":[]}}]},{"id":13,"user_id":"41","order_number":"ORD-1759125149","total_amount":89.99,"status":"confirmed","shipping_address":"{\"street\":\"5B\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T05:52:29.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","items":[{"id":14,"order_id":"13","product_id":"2","quantity":"1","price":"89.99","created_at":"2025-09-29T05:52:29.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":12,"user_id":"41","order_number":"ORD-1759123613","total_amount":89.99,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T05:26:53.000000Z","updated_at":"2025-09-29T05:26:53.000000Z","items":[{"id":13,"order_id":"12","product_id":"2","quantity":"1","price":"89.99","created_at":"2025-09-29T05:26:53.000000Z","updated_at":"2025-09-29T05:26:53.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":11,"user_id":"41","order_number":"ORD-1759122269","total_amount":89.99,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T05:04:29.000000Z","updated_at":"2025-09-29T05:04:29.000000Z","items":[{"id":12,"order_id":"11","product_id":"2","quantity":"1","price":"89.99","created_at":"2025-09-29T05:04:29.000000Z","updated_at":"2025-09-29T05:04:29.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":10,"user_id":"41","order_number":"ORD-1759122086","total_amount":89.99,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T05:01:26.000000Z","updated_at":"2025-09-29T05:01:26.000000Z","items":[{"id":11,"order_id":"10","product_id":"2","quantity":"1","price":"89.99","created_at":"2025-09-29T05:01:26.000000Z","updated_at":"2025-09-29T05:01:26.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":9,"user_id":"41","order_number":"ORD-1759121730","total_amount":89.99,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"Pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-29T04:55:30.000000Z","updated_at":"2025-09-29T04:55:30.000000Z","items":[{"id":10,"order_id":"9","product_id":"2","quantity":"1","price":"89.99","created_at":"2025-09-29T04:55:30.000000Z","updated_at":"2025-09-29T04:55:30.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":8,"user_id":"41","order_number":"ORD-1759085069","total_amount":269.96999999999997,"status":"confirmed","shipping_address":"{\"street\":\"5B\",\"city\":\"lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-28T18:44:29.000000Z","updated_at":"2025-09-28T18:44:29.000000Z","items":[{"id":9,"order_id":"8","product_id":"2","quantity":"3","price":"89.99","created_at":"2025-09-28T18:44:29.000000Z","updated_at":"2025-09-28T18:44:29.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":7,"user_id":"41","order_number":"ORD-1759084253","total_amount":269.96999999999997,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-28T18:30:53.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","items":[{"id":8,"order_id":"7","product_id":"2","quantity":"3","price":"89.99","created_at":"2025-09-28T18:30:53.000000Z","updated_at":"2025-09-28T18:30:53.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]},{"id":6,"user_id":"41","order_number":"ORD-1759080786","total_amount":269.96999999999997,"status":"confirmed","shipping_address":"{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"12345\",\"country\":\"pk\"}","billing_address":null,"order_date":null,"shipped_at":null,"delivered_at":null,"created_at":"2025-09-28T17:33:06.000000Z","updated_at":"2025-09-28T17:33:06.000000Z","items":[{"id":7,"order_id":"6","product_id":"2","quantity":"3","price":"89.99","created_at":"2025-09-28T17:33:06.000000Z","updated_at":"2025-09-28T17:33:06.000000Z","product":{"id":2,"name":"Essential Oil Diffuser","slug":"essential-oil-diffuser","description":"Ultrasonic aromatherapy diffuser with LED lights and timer settings. Create a calming atmosphere for relaxation and stress relief.","short_description":"Ultrasonic aromatherapy diffuser with LED lights","price":"89.99","sale_price":"69.99","sku":"WEL002","stock_quantity":"0","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":false,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"1","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T05:52:29.000000Z","product_specifications":[]}}]}]
/// pagination : {"current_page":1,"last_page":2,"per_page":10,"total":14,"from":1,"to":10,"has_more_pages":true}

GetOrderModel getOrderModelFromJson(String str) => GetOrderModel.fromJson(json.decode(str));
String getOrderModelToJson(GetOrderModel data) => json.encode(data.toJson());
class GetOrderModel {
  GetOrderModel({
      this.success, 
      this.message, 
      this.data, 
      this.pagination,});

  GetOrderModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(GetOrderData.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  bool? success;
  String? message;
  List<GetOrderData>? data;
  Pagination? pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      map['pagination'] = pagination?.toJson();
    }
    return map;
  }

}

/// current_page : 1
/// last_page : 2
/// per_page : 10
/// total : 14
/// from : 1
/// to : 10
/// has_more_pages : true

Pagination paginationFromJson(String str) => Pagination.fromJson(json.decode(str));
String paginationToJson(Pagination data) => json.encode(data.toJson());
class Pagination {
  Pagination({
      this.currentPage, 
      this.lastPage, 
      this.perPage, 
      this.total, 
      this.from, 
      this.to, 
      this.hasMorePages,});

  Pagination.fromJson(dynamic json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
    from = json['from'];
    to = json['to'];
    hasMorePages = json['has_more_pages'];
  }
  dynamic currentPage;
  dynamic lastPage;
  dynamic perPage;
  dynamic total;
  dynamic from;
  dynamic to;
  bool? hasMorePages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = currentPage;
    map['last_page'] = lastPage;
    map['per_page'] = perPage;
    map['total'] = total;
    map['from'] = from;
    map['to'] = to;
    map['has_more_pages'] = hasMorePages;
    return map;
  }

}

/// id : 15
/// user_id : "41"
/// order_number : "ORD-1759126403"
/// total_amount : 39.99
/// status : "confirmed"
/// shipping_address : "{\"street\":\"5b\",\"city\":\"Lahore\",\"postal_code\":\"123456\",\"country\":\"pk\"}"
/// billing_address : null
/// order_date : null
/// shipped_at : null
/// delivered_at : null
/// created_at : "2025-09-29T06:13:23.000000Z"
/// updated_at : "2025-09-29T06:13:23.000000Z"
/// items : [{"id":16,"order_id":"15","product_id":"3","quantity":"1","price":"39.99","created_at":"2025-09-29T06:13:23.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product":{"id":3,"name":"Resistance Band Set","slug":"resistance-band-set","description":"Complete set of 5 resistance bands with varying resistance levels. Includes door anchor, handles, and ankle straps for full-body workouts.","short_description":"Complete resistance band set for full-body workouts","price":"39.99","sale_price":null,"sku":"FIT001","stock_quantity":"48","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":true,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"2","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product_specifications":[]}}]

GetOrderData dataFromJson(String str) => GetOrderData.fromJson(json.decode(str));
String dataToJson(GetOrderData data) => json.encode(data.toJson());
class GetOrderData {
  GetOrderData({
      this.id, 
      this.userId, 
      this.orderNumber, 
      this.totalAmount, 
      this.status, 
      this.shippingAddress, 
      this.billingAddress, 
      this.orderDate, 
      this.shippedAt, 
      this.deliveredAt, 
      this.createdAt, 
      this.updatedAt, 
      this.items,});

  GetOrderData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    orderNumber = json['order_number'];
    totalAmount = json['total_amount'];
    status = json['status'];
    shippingAddress = json['shipping_address'].toString();
    billingAddress = json['billing_address'];
    orderDate = json['order_date'];
    shippedAt = json['shipped_at'];
    deliveredAt = json['delivered_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['items'] != null) {
      items = (json['items'] as List)
          .map((v) => Items.fromJson(v))
          .toList();
    }
  }
  dynamic id;
  String? userId;
  String? orderNumber;
  dynamic totalAmount;
  String? status;
  String? shippingAddress;
  dynamic billingAddress;
  dynamic orderDate;
  dynamic shippedAt;
  dynamic deliveredAt;
  String? createdAt;
  String? updatedAt;
  List<Items>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['order_number'] = orderNumber;
    map['total_amount'] = totalAmount;
    map['status'] = status;
    map['shipping_address'] = shippingAddress;
    map['billing_address'] = billingAddress;
    map['order_date'] = orderDate;
    map['shipped_at'] = shippedAt;
    map['delivered_at'] = deliveredAt;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 16
/// order_id : "15"
/// product_id : "3"
/// quantity : "1"
/// price : "39.99"
/// created_at : "2025-09-29T06:13:23.000000Z"
/// updated_at : "2025-09-29T06:13:23.000000Z"
/// product : {"id":3,"name":"Resistance Band Set","slug":"resistance-band-set","description":"Complete set of 5 resistance bands with varying resistance levels. Includes door anchor, handles, and ankle straps for full-body workouts.","short_description":"Complete resistance band set for full-body workouts","price":"39.99","sale_price":null,"sku":"FIT001","stock_quantity":"48","images":null,"featured_image":"http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg","specifications":[],"is_featured":true,"is_active":true,"weight":null,"dimensions":null,"meta_title":null,"meta_description":null,"category_id":"2","created_at":"2025-09-07T06:31:01.000000Z","updated_at":"2025-09-29T06:13:23.000000Z","product_specifications":[]}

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
  String? orderId;
  String? productId;
  String? quantity;
  String? price;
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

/// id : 3
/// name : "Resistance Band Set"
/// slug : "resistance-band-set"
/// description : "Complete set of 5 resistance bands with varying resistance levels. Includes door anchor, handles, and ankle straps for full-body workouts."
/// short_description : "Complete resistance band set for full-body workouts"
/// price : "39.99"
/// sale_price : null
/// sku : "FIT001"
/// stock_quantity : "48"
/// images : null
/// featured_image : "http://fitwnata.dynamicdev.tech/storage/products/featured/jOJx94Qny7g0EqxUXlId4lAuSRmh7O6MYwMoH88L.jpg"
/// specifications : []
/// is_featured : true
/// is_active : true
/// weight : null
/// dimensions : null
/// meta_title : null
/// meta_description : null
/// category_id : "2"
/// created_at : "2025-09-07T06:31:01.000000Z"
/// updated_at : "2025-09-29T06:13:23.000000Z"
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
      this.specifications, 
      this.isFeatured, 
      this.isActive, 
      this.weight, 
      this.dimensions, 
      this.metaTitle, 
      this.metaDescription, 
      this.categoryId, 
      this.createdAt, 
      this.updatedAt, 
      this.productSpecifications,});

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
  String? price;
  dynamic salePrice;
  String? sku;
  String? stockQuantity;
  dynamic images;
  String? featuredImage;
  List<dynamic>? specifications;
  bool? isFeatured;
  bool? isActive;
  dynamic weight;
  dynamic dimensions;
  dynamic metaTitle;
  dynamic metaDescription;
  String? categoryId;
  String? createdAt;
  String? updatedAt;
  List<dynamic>? productSpecifications;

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
    if (specifications != null) {
      map['specifications'] = specifications?.map((v) => v.toJson()).toList();
    }
    map['is_featured'] = isFeatured;
    map['is_active'] = isActive;
    map['weight'] = weight;
    map['dimensions'] = dimensions;
    map['meta_title'] = metaTitle;
    map['meta_description'] = metaDescription;
    map['category_id'] = categoryId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (productSpecifications != null) {
      map['product_specifications'] = productSpecifications?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}