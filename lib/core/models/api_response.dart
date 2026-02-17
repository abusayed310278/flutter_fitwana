/// Base API response model following the documented response format
class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final MetaData? meta;
  final Map<String, dynamic>? errors;
  final int? statusCode; // 🔹 Added this to match ApiService

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.meta,
    this.errors,
    this.statusCode,
  });

  /// Factory for creating ApiResponse from JSON
  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic)? fromJsonT, {
        bool useFullJson = false, // 🔹 NEW flag
      }) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: fromJsonT != null
          ? fromJsonT(useFullJson ? json : json['data'])
          : (useFullJson ? json : json['data']),
      meta: json['meta'] != null ? MetaData.fromJson(json['meta']) : null,
      errors: json['errors'],
      statusCode: json['status_code'], // optional if backend provides it
    );
  }

  /// 🔹 Factory for failures
  factory ApiResponse.failure({
    String? message,
    int? statusCode,
    Map<String, dynamic>? errors,
  }) {
    return ApiResponse<T>(
      success: false,
      message: message ?? 'Something went wrong',
      data: null,
      meta: null,
      errors: errors,
      statusCode: statusCode,
    );
  }

  /// 🔹 (Optional) Factory for success responses
  factory ApiResponse.success(
      T data, {
        String message = 'Success',
        MetaData? meta,
        int? statusCode,
      }) {
    return ApiResponse<T>(
      success: true,
      message: message,
      data: data,
      meta: meta,
      statusCode: statusCode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data,
      'meta': meta?.toJson(),
      'errors': errors,
      'status_code': statusCode,
    };
  }
}

/// Pagination metadata
class MetaData {
  final int? currentPage;
  final int? total;
  final int? perPage;
  final int? lastPage;
  final String? path;
  final String? nextPageUrl;
  final String? prevPageUrl;

  MetaData({
    this.currentPage,
    this.total,
    this.perPage,
    this.lastPage,
    this.path,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) {
    return MetaData(
      currentPage: json['current_page'],
      total: json['total'],
      perPage: json['per_page'],
      lastPage: json['last_page'],
      path: json['path'],
      nextPageUrl: json['next_page_url'],
      prevPageUrl: json['prev_page_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'total': total,
      'per_page': perPage,
      'last_page': lastPage,
      'path': path,
      'next_page_url': nextPageUrl,
      'prev_page_url': prevPageUrl,
    };
  }
}

/// API Exception class for handling errors
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  ApiException({
    required this.message,
    this.statusCode,
    this.errors,
  });

  @override
  String toString() {
    return 'ApiException: $message (Status: $statusCode)';
  }
}

/// Subscription Required Exception for handling subscription-related errors
class SubscriptionRequiredException implements Exception {
  final String message;
  final String currentTier;
  final String requiredTier;
  final String? upgradeUrl;

  SubscriptionRequiredException({
    required this.message,
    required this.currentTier,
    required this.requiredTier,
    this.upgradeUrl,
  });

  @override
  String toString() {
    return 'SubscriptionRequiredException: $message (Current Tier: $currentTier, Required Tier: $requiredTier)';
  }
}
