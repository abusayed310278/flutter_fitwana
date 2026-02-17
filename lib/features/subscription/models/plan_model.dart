/// Plan model representing a subscription plan
class Plan {
  final int id;
  final String name;
  final String slug;
  final String description;
  final String price;
  final String formattedPrice;
  final String interval;
  final String type;
  final List<String> features;
  final bool isPopular;
  final String? stripePlanId;

  Plan({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.price,
    required this.formattedPrice,
    required this.interval,
    required this.type,
    required this.features,
    required this.isPopular,
    this.stripePlanId,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    try {
      List<String> featuresList = [];
      if (json['features'] != null && json['features'] is List) {
        featuresList = (json['features'] as List).map((e) => e.toString()).toList();
      }

      return Plan(
        id: json['id'] as int,
        name: json['name'] as String,
        slug: json['slug'] as String,
        description: json['description'] as String,
        price: json['price'] as String,
        formattedPrice: json['formatted_price'] as String,
        interval: json['interval'] as String,
        type: json['type'] as String,
        features: featuresList,
        isPopular: json['is_popular'] as bool,
        stripePlanId: json['stripe_plan_id'] as String?,
      );
    } catch (e) {
      print('Error creating Plan from JSON: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'price': price,
      'formatted_price': formattedPrice,
      'interval': interval,
      'type': type,
      'features': features,
      'is_popular': isPopular,
      'stripe_plan_id': stripePlanId,
    };
  }
}