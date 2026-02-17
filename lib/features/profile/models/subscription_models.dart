/// Subscription plan model
class SubscriptionPlan {
  final String id;
  final String name;
  final String description;
  final double price;
  final String currency;
  final String interval; // 'month', 'year'
  final List<String> features;
  final bool isPopular;
  final bool isBestValue;

  SubscriptionPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.currency,
    required this.interval,
    required this.features,
    this.isPopular = false,
    this.isBestValue = false,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      currency: json['currency'],
      interval: json['interval'],
      features: List<String>.from(json['features']),
      isPopular: json['is_popular'] ?? false,
      isBestValue: json['is_best_value'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'currency': currency,
      'interval': interval,
      'features': features,
      'is_popular': isPopular,
      'is_best_value': isBestValue,
    };
  }
}

/// User subscription model
class UserSubscription {
  final String id;
  final String planId;
  final String status; // 'active', 'canceled', 'past_due', etc.
  final DateTime currentPeriodStart;
  final DateTime currentPeriodEnd;
  final bool cancelAtPeriodEnd;
  final SubscriptionPlan? plan;

  UserSubscription({
    required this.id,
    required this.planId,
    required this.status,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.cancelAtPeriodEnd,
    this.plan,
  });

  factory UserSubscription.fromJson(Map<String, dynamic> json) {
    return UserSubscription(
      id: json['id'],
      planId: json['plan_id'],
      status: json['status'],
      currentPeriodStart: DateTime.parse(json['current_period_start']),
      currentPeriodEnd: DateTime.parse(json['current_period_end']),
      cancelAtPeriodEnd: json['cancel_at_period_end'] ?? false,
      plan: json['plan'] != null ? SubscriptionPlan.fromJson(json['plan']) : null,
    );
  }

  bool get isActive => status == 'active';
  bool get isCanceled => status == 'canceled';
  bool get isPastDue => status == 'past_due';
}

/// Billing history item
class BillingHistoryItem {
  final String id;
  final DateTime date;
  final double amount;
  final String currency;
  final String status; // 'paid', 'pending', 'failed'
  final String? invoiceUrl;
  final String description;

  BillingHistoryItem({
    required this.id,
    required this.date,
    required this.amount,
    required this.currency,
    required this.status,
    this.invoiceUrl,
    required this.description,
  });

  factory BillingHistoryItem.fromJson(Map<String, dynamic> json) {
    return BillingHistoryItem(
      id: json['id'],
      date: DateTime.parse(json['date']),
      amount: json['amount'].toDouble(),
      currency: json['currency'],
      status: json['status'],
      invoiceUrl: json['invoice_url'],
      description: json['description'],
    );
  }
}