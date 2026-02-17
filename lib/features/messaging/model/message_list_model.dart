import 'dart:convert';
/// status : true
/// message : "Coach Message List"
/// data : [{"id":1,"customer_id":"14","coach_id":"4","sender_id":"4","status":"1","created_at":"2025-10-29T07:30:48.000000Z","updated_at":"2025-10-29T07:30:48.000000Z","messages":[{"id":1,"chat_id":"1","sender_id":"4","receiver_id":"14","message":"Hello, How are you doing?","attachment":"https://fitw.devdioxide.com/assets/images/default-product.png","created_at":"2025-10-29T07:30:48.000000Z","updated_at":"2025-10-29T07:30:48.000000Z"}],"customer":{"id":14,"name":"Grace","email":"grace@example.com","email_verified_at":"2025-09-07T07:00:40.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":"1","created_at":"2025-09-07T06:49:13.000000Z","updated_at":"2025-09-07T07:00:42.000000Z","last_name":"Anderson","display_name":"Grace Anderson","whatsapp":null,"phone":"+1234567802","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending"},"coach":{"id":4,"name":"Sarah","email":"sarah.coach@fitwnata.com","email_verified_at":"2025-09-07T07:00:36.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":"1","created_at":"2025-09-07T06:49:13.000000Z","updated_at":"2025-10-29T02:21:57.000000Z","last_name":"Thompson","display_name":"Coach Sarah","whatsapp":null,"phone":"+1234567892","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"approved"}}]

MessageListModel messageListModelFromJson(String str) => MessageListModel.fromJson(json.decode(str));
String messageListModelToJson(MessageListModel data) => json.encode(data.toJson());
class MessageListModel {
  MessageListModel({
      this.status, 
      this.message, 
      this.data,});

  MessageListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  List<Data>? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 1
/// customer_id : "14"
/// coach_id : "4"
/// sender_id : "4"
/// status : "1"
/// created_at : "2025-10-29T07:30:48.000000Z"
/// updated_at : "2025-10-29T07:30:48.000000Z"
/// messages : [{"id":1,"chat_id":"1","sender_id":"4","receiver_id":"14","message":"Hello, How are you doing?","attachment":"https://fitw.devdioxide.com/assets/images/default-product.png","created_at":"2025-10-29T07:30:48.000000Z","updated_at":"2025-10-29T07:30:48.000000Z"}]
/// customer : {"id":14,"name":"Grace","email":"grace@example.com","email_verified_at":"2025-09-07T07:00:40.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":"1","created_at":"2025-09-07T06:49:13.000000Z","updated_at":"2025-09-07T07:00:42.000000Z","last_name":"Anderson","display_name":"Grace Anderson","whatsapp":null,"phone":"+1234567802","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"pending"}
/// coach : {"id":4,"name":"Sarah","email":"sarah.coach@fitwnata.com","email_verified_at":"2025-09-07T07:00:36.000000Z","social_id":null,"social_provider":null,"stripe_customer_id":null,"is_active":"1","created_at":"2025-09-07T06:49:13.000000Z","updated_at":"2025-10-29T02:21:57.000000Z","last_name":"Thompson","display_name":"Coach Sarah","whatsapp":null,"phone":"+1234567892","bio":null,"profile_photo_url":"https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80","status":"approved"}

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      this.id, 
      this.customerId, 
      this.coachId, 
      this.senderId, 
      this.status, 
      this.createdAt, 
      this.updatedAt, 
      this.messages, 
      this.customer, 
      this.coach,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    customerId = json['customer_id'];
    coachId = json['coach_id'];
    senderId = json['sender_id'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['messages'] != null) {
      messages = [];
      json['messages'].forEach((v) {
        messages?.add(Messages.fromJson(v));
      });
    }
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    coach = json['coach'] != null ? Coach.fromJson(json['coach']) : null;
  }
  num? id;
  String? customerId;
  String? coachId;
  String? senderId;
  String? status;
  String? createdAt;
  String? updatedAt;
  List<Messages>? messages;
  Customer? customer;
  Coach? coach;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['customer_id'] = customerId;
    map['coach_id'] = coachId;
    map['sender_id'] = senderId;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (messages != null) {
      map['messages'] = messages?.map((v) => v.toJson()).toList();
    }
    if (customer != null) {
      map['customer'] = customer?.toJson();
    }
    if (coach != null) {
      map['coach'] = coach?.toJson();
    }
    return map;
  }

}

/// id : 4
/// name : "Sarah"
/// email : "sarah.coach@fitwnata.com"
/// email_verified_at : "2025-09-07T07:00:36.000000Z"
/// social_id : null
/// social_provider : null
/// stripe_customer_id : null
/// is_active : "1"
/// created_at : "2025-09-07T06:49:13.000000Z"
/// updated_at : "2025-10-29T02:21:57.000000Z"
/// last_name : "Thompson"
/// display_name : "Coach Sarah"
/// whatsapp : null
/// phone : "+1234567892"
/// bio : null
/// profile_photo_url : "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80"
/// status : "approved"

Coach coachFromJson(String str) => Coach.fromJson(json.decode(str));
String coachToJson(Coach data) => json.encode(data.toJson());
class Coach {
  Coach({
      this.id, 
      this.name, 
      this.email, 
      this.emailVerifiedAt, 
      this.socialId, 
      this.socialProvider, 
      this.stripeCustomerId, 
      this.isActive, 
      this.createdAt, 
      this.updatedAt, 
      this.lastName, 
      this.displayName, 
      this.whatsapp, 
      this.phone, 
      this.bio, 
      this.profilePhotoUrl, 
      this.status,});

  Coach.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    socialId = json['social_id'];
    socialProvider = json['social_provider'];
    stripeCustomerId = json['stripe_customer_id'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    lastName = json['last_name'];
    displayName = json['display_name'];
    whatsapp = json['whatsapp'];
    phone = json['phone'];
    bio = json['bio'];
    profilePhotoUrl = json['profile_photo_url'];
    status = json['status'];
  }
  num? id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  dynamic socialId;
  dynamic socialProvider;
  dynamic stripeCustomerId;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  String? lastName;
  String? displayName;
  dynamic whatsapp;
  String? phone;
  dynamic bio;
  String? profilePhotoUrl;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['social_id'] = socialId;
    map['social_provider'] = socialProvider;
    map['stripe_customer_id'] = stripeCustomerId;
    map['is_active'] = isActive;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['last_name'] = lastName;
    map['display_name'] = displayName;
    map['whatsapp'] = whatsapp;
    map['phone'] = phone;
    map['bio'] = bio;
    map['profile_photo_url'] = profilePhotoUrl;
    map['status'] = status;
    return map;
  }

}

/// id : 14
/// name : "Grace"
/// email : "grace@example.com"
/// email_verified_at : "2025-09-07T07:00:40.000000Z"
/// social_id : null
/// social_provider : null
/// stripe_customer_id : null
/// is_active : "1"
/// created_at : "2025-09-07T06:49:13.000000Z"
/// updated_at : "2025-09-07T07:00:42.000000Z"
/// last_name : "Anderson"
/// display_name : "Grace Anderson"
/// whatsapp : null
/// phone : "+1234567802"
/// bio : null
/// profile_photo_url : "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80"
/// status : "pending"

Customer customerFromJson(String str) => Customer.fromJson(json.decode(str));
String customerToJson(Customer data) => json.encode(data.toJson());
class Customer {
  Customer({
      this.id, 
      this.name, 
      this.email, 
      this.emailVerifiedAt, 
      this.socialId, 
      this.socialProvider, 
      this.stripeCustomerId, 
      this.isActive, 
      this.createdAt, 
      this.updatedAt, 
      this.lastName, 
      this.displayName, 
      this.whatsapp, 
      this.phone, 
      this.bio, 
      this.profilePhotoUrl, 
      this.status,});

  Customer.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    socialId = json['social_id'];
    socialProvider = json['social_provider'];
    stripeCustomerId = json['stripe_customer_id'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    lastName = json['last_name'];
    displayName = json['display_name'];
    whatsapp = json['whatsapp'];
    phone = json['phone'];
    bio = json['bio'];
    profilePhotoUrl = json['profile_photo_url'];
    status = json['status'];
  }
  num? id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  dynamic socialId;
  dynamic socialProvider;
  dynamic stripeCustomerId;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  String? lastName;
  String? displayName;
  dynamic whatsapp;
  String? phone;
  dynamic bio;
  String? profilePhotoUrl;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['social_id'] = socialId;
    map['social_provider'] = socialProvider;
    map['stripe_customer_id'] = stripeCustomerId;
    map['is_active'] = isActive;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['last_name'] = lastName;
    map['display_name'] = displayName;
    map['whatsapp'] = whatsapp;
    map['phone'] = phone;
    map['bio'] = bio;
    map['profile_photo_url'] = profilePhotoUrl;
    map['status'] = status;
    return map;
  }

}

/// id : 1
/// chat_id : "1"
/// sender_id : "4"
/// receiver_id : "14"
/// message : "Hello, How are you doing?"
/// attachment : "https://fitw.devdioxide.com/assets/images/default-product.png"
/// created_at : "2025-10-29T07:30:48.000000Z"
/// updated_at : "2025-10-29T07:30:48.000000Z"

Messages messagesFromJson(String str) => Messages.fromJson(json.decode(str));
String messagesToJson(Messages data) => json.encode(data.toJson());
class Messages {
  Messages({
      this.id, 
      this.chatId, 
      this.senderId, 
      this.receiverId, 
      this.message, 
      this.attachment, 
      this.createdAt, 
      this.updatedAt,});

  Messages.fromJson(dynamic json) {
    id = json['id'];
    chatId = json['chat_id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    message = json['message'];
    attachment = json['attachment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? chatId;
  String? senderId;
  String? receiverId;
  String? message;
  String? attachment;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['chat_id'] = chatId;
    map['sender_id'] = senderId;
    map['receiver_id'] = receiverId;
    map['message'] = message;
    map['attachment'] = attachment;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}