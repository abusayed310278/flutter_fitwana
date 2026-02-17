import 'package:fitwnata_app/features/shop/models/order_placed_model.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import '../core/services/api_service.dart';
import '../core/constants/api_constants.dart';
import '../core/constants/payment_constants.dart';
import '../features/shop/models/cart_model.dart'; // Import shop module's CartItem

class PaymentService {
  final ApiService _apiService = ApiService.instance;

  static PaymentService? _instance;
  static PaymentService get instance {
    _instance ??= PaymentService._internal();
    return _instance!;
  }

  PaymentService._internal();

  /// Initialize Stripe
  Future<void> initializeStripe() async {
    Stripe.publishableKey = PaymentConstants.stripePublishableKey;
    await Stripe.instance.applySettings();
  }

  /// Process subscription payment
  Future<PaymentResult> processSubscriptionPayment({
    required String planId,
    required double amount,
    required String currency,
  }) async {
    try {
      // Create payment intent on server
      final paymentIntentResponse = await ApiService.instance.post(
        ApiConstants.subscriptionSubscribe,
        data: {
          'plan_id': planId,
          'amount': amount,
          'currency': currency,
          'stripe_secret_key': PaymentConstants.stripeSecretKey, // Pass secret key to backend
        },
      );

      if (!paymentIntentResponse.success) {
        return PaymentResult(
          success: false,
          error: paymentIntentResponse.message,
        );
      }

      final clientSecret = paymentIntentResponse.data['client_secret'];
      
      // Confirm payment with Stripe
      final paymentIntent = await Stripe.instance.confirmPayment(
        paymentIntentClientSecret: clientSecret,
        data: const PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ),
      );

      if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
        return PaymentResult(
          success: true,
          paymentIntentId: paymentIntent.id,
        );
      } else {
        return PaymentResult(
          success: false,
          error: 'Payment failed: ${paymentIntent.status}',
        );
      }
    } catch (e) {
      return PaymentResult(
        success: false,
        error: e.toString(),
      );
    }
  }

  /// Process shop checkout payment
  Future<OrderPlacedModel> processCheckoutPayment({
    Map<String, dynamic>? shippingInfo,
    required String stripeToken,
  }) async {
    try {
      final checkoutResponse = await _apiService.post<OrderPlacedData>(
        ApiConstants.shopCheckout,
        data: {
          'shipping_address': shippingInfo,
          'stripe_token': stripeToken,
        },
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            print(
                'ShopService.processCheckoutPayment: Received JSON data: $json');
            return OrderPlacedData.fromJson(json);
          } else {
            throw Exception(
                'Unexpected JSON structure in checkout response data');
          }
        },
      );

      print("checkoutResponse.success => ${checkoutResponse.success}");
      print("checkoutResponse.message => ${checkoutResponse.message}");
      print("checkoutResponse.data => ${checkoutResponse.data}");

      // Now map into your wrapper model
      return OrderPlacedModel(
        success: checkoutResponse.success,
        message: checkoutResponse.message,
        data: checkoutResponse.data,
      );
    } catch (e) {
      print("Checkout error: $e");
      return OrderPlacedModel(success: false, message: e.toString());
    }
  }



}

/// Payment result model
class PaymentResult {
  final bool success;
  final String? error;
  final String? paymentIntentId;
  final String? orderId;

  PaymentResult({
    required this.success,
    this.error,
    this.paymentIntentId,
    this.orderId,
  });
}