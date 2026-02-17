/// Payment method model representing a user's saved payment method
class PaymentMethod {
  final String id;
  final String type; // 'card', 'paypal', etc.
  final String? last4; // Last 4 digits of card
  final String? brand; // Card brand (Visa, Mastercard, etc.)
  final int? expMonth; // Expiration month
  final int? expYear; // Expiration year
  bool isDefault; // Whether this is the default payment method (not final so it can be updated)

  PaymentMethod({
    required this.id,
    required this.type,
    this.last4,
    this.brand,
    this.expMonth,
    this.expYear,
    required this.isDefault,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: json['id'] as String,
      type: json['type'] as String,
      last4: json['last4'] as String?,
      brand: json['brand'] as String?,
      expMonth: json['exp_month'] as int?,
      expYear: json['exp_year'] as int?,
      isDefault: json['is_default'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'last4': last4,
      'brand': brand,
      'exp_month': expMonth,
      'exp_year': expYear,
      'is_default': isDefault,
    };
  }

  /// Get a display name for the payment method
  String get displayName {
    if (type == 'card' && brand != null && last4 != null) {
      return '$brand ending in $last4';
    } else if (type == 'card') {
      return 'Credit/Debit Card';
    } else {
      return type;
    }
  }

  /// Get expiration date as a formatted string
  String? get expirationDate {
    if (expMonth != null && expYear != null) {
      return '${expMonth.toString().padLeft(2, '0')}/${expYear.toString().substring(2)}';
    }
    return null;
  }
}