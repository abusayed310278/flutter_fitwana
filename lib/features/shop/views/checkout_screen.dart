import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/features/shop/controllers/stripe_payment_controller.dart';
import 'package:fitwnata_app/features/shop/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/services/payment_service.dart';
import 'package:fitwnata_app/core/models/api_response.dart';
import '../../../core/app_colors.dart';
import '../models/cart_model.dart'; // Import the CartItem model
import '../controllers/shop_controller.dart'; // Add this import
import 'order_confirmation_screen.dart'; // Import OrderConfirmationScreen

// --- CONSTANTS ---


class CheckoutScreen extends StatefulWidget {
  final List<CartItem> cartItems; // Use CartItem instead of ShoppingCartItem
  
  const CheckoutScreen({Key? key, required this.cartItems}) : super(key: key);

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final PaymentService _paymentService = PaymentService.instance;
  final ShopController _shopController = Get.find(); // Add shop controller
  final _formKey = GlobalKey<FormState>();
  final _cardFormkey = GlobalKey<FormState>();
  final CardFormEditController _cardFormController = CardFormEditController();
  final ProfileController _profileController = Get.put(ProfileController());

  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;



  // Form controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _countryCode = TextEditingController();
  final _cityController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  
  bool _isLoading = false;
  bool _saveInfo = true;
  late List<CartItem> _cartItems; // Add this to track cart items
  final StripePaymentController stripePaymentController =
  Get.put(StripePaymentController());
  @override
  void initState() {
    super.initState();
    _cartItems = List.from(widget.cartItems); // Initialize with passed cart items
    if(_profileController.user.value!.name!=null){
      _nameController.text =_profileController.user.value!.name!;

    }
    if(_profileController.user.value!.email!=null){
      _emailController.text =_profileController.user.value!.email!;

    }
    // Pre-fill user info if available
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _zipCodeController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        labelStyle:  TextStyle(color: AppColors.kTextColorSecondary),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.kPrimaryColor, width: 2),
        ),
      ),
      validator: validator,
    );
  }

  /// Build an order item for the checkout summary
  Widget _buildOrderItem(CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.kBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: item.imageUrl != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: _NetworkImageWithDiagnostics(
                          imageUrl: item.imageUrl!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      )
                    : const Icon(Icons.shopping_bag_outlined, color: AppColors.kTextColorSecondary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.kTextColorPrimary),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(

                      'MUR ${item.salePrice==0.0?item.price.toStringAsFixed(2):item.salePrice!.toStringAsFixed(2)} × ${item.quantity}',
                      style: const TextStyle(color: AppColors.kTextColorSecondary),
                    ),
                  ],
                ),
              ),
              Text(
                'MUR ${item.totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.kTextColorPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildOrderSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isTotal ? AppColors.kTextColorPrimary : AppColors.kTextColorSecondary,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.kTextColorPrimary,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.kBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.kTextColorPrimary),
          onPressed: () => Get.back(),
        ),
        title: const Text('Checkout', style: TextStyle(color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Shipping Information',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.kTextColorPrimary),
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _nameController,
                  label: 'Full Name',
                  validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => value!.isEmpty ? 'Please enter your email' : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _addressController,
                  label: 'Address',
                  validator: (value) => value!.isEmpty ? 'Please enter your address' : null,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _cityController,
                        label: 'City',
                        validator: (value) => value!.isEmpty ? 'Please enter your city' : null,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        controller: _zipCodeController,
                        label: 'ZIP Code',
                        validator: (value) => value!.isEmpty ? 'Please enter ZIP code' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _countryCode,
                  label: 'Country Code',
                  validator: (value) => value!.isEmpty ? 'Please enter your address' : null,
                ),

                const SizedBox(height: 24),
                const Text(
                  'Order Summary',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.kTextColorPrimary),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: [
                      ..._cartItems.map((item) => _buildOrderItem(item)).toList(), // Use _cartItems instead of widget.cartItems
                      const Divider(height: 32),
                      // _buildOrderSummaryRow('Subtotal', 'MUR ${_subtotal.toStringAsFixed(2)}'),
                      // _buildOrderSummaryRow('Shipping', _shipping == 0 ? 'FREE' : 'MUR ${_shipping.toStringAsFixed(2)}'),
                      _buildOrderSummaryRow('Total', 'MUR ${_total.toStringAsFixed(2)}', isTotal: true),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Payment Method',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.kTextColorPrimary),
                ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CreditCardWidget(
                      cardNumber: cardNumber,
                      expiryDate: expiryDate,
                      cardHolderName: cardHolderName,
                      cvvCode: cvvCode,
                      showBackView: isCvvFocused,
                      isHolderNameVisible: true,
                      obscureCardNumber: true,
                      obscureCardCvv: true,
                      isChipVisible: true,
                      cardBgColor: AppColors.backgroundColor,
                      onCreditCardWidgetChange: (_) {},
                    ),

                    const SizedBox(height: 5),

                    // Visible Form for user input
                    CreditCardForm(
                      formKey: _cardFormkey,
                      obscureCvv: true,
                      obscureNumber: false,
                      cardNumber: cardNumber,
                      cvvCode: cvvCode,
                      expiryDate: expiryDate,
                      cardHolderName: cardHolderName,
                      onCreditCardModelChange: onCreditCardModelChange,
                      inputConfiguration:  InputConfiguration(
                        cardNumberDecoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                          focusedBorder:OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelStyle: TextStyle(color: AppColors.kPrimaryColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelText: 'Card Number',
                          hintText: 'XXXX XXXX XXXX XXXX',
                        ),
                        expiryDateDecoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                          focusedBorder:OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelStyle: TextStyle(color: AppColors.kPrimaryColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelText: 'Expiry Date',
                          hintText: 'MM/YY',
                        ),
                        cvvCodeDecoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                          focusedBorder:OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelStyle: TextStyle(color: AppColors.kPrimaryColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelText: 'CVV',
                          hintText: 'XXX',
                        ),
                        cardHolderDecoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                          focusedBorder:OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelStyle: TextStyle(color: AppColors.kPrimaryColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color: AppColors.kPrimaryColor)),
                          labelText: 'Card Holder Name',
                          hintText: 'Card Holder',
                        ),
                        cardNumberTextStyle: TextStyle(color: Colors.black),
                        expiryDateTextStyle: TextStyle(color: Colors.black),
                        cvvCodeTextStyle: TextStyle(color: Colors.black),
                        cardHolderTextStyle: TextStyle(color: Colors.black),
                      ),
                      isHolderNameVisible: true,
                      isCardNumberVisible: true,
                      isExpiryDateVisible: true,
                      enableCvv: true,
                    ),

                    // Hidden Stripe form (for tokenization)
                    Offstage(
                      offstage: true,
                      child: CardFormField(
                        countryCode: "MUR",dangerouslyUpdateFullCardDetails: true,

                        style: CardFormStyle(
                          placeholderColor: AppColors.kLightGreyColor,
                          backgroundColor: AppColors.white,
                          borderColor: AppColors.kPrimaryColor,
                          borderWidth: 1,
                          borderRadius: 12,
                          cursorColor: AppColors.kPrimaryColor,
                          textColor: AppColors.kTextColorPrimary,
                          fontSize: 16,
                        ),
                        controller: _cardFormController,
                        onCardChanged: (cardDetails) {
                          stripePaymentController.isCardComplete.value =
                              cardDetails?.complete ?? false;
                        },
                      ),
                    ),

                    // const SizedBox(height: 24),

                    // Pay Now Button
                    // stripePaymentController.isLoader.value
                    //     ? const Center(child: CircularProgressIndicator())
                    //     : appButton(
                    //   "Pay Now",
                    //   fontSize: 18,
                    //   onTap: () => handlePay(context),
                    //   btnColor:
                    //   stripePaymentController.isCardComplete.value
                    //       ? AppColors.kPrimaryColor
                    //       : AppColors.kLightGreyColor,
                    // ),

                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed:()=> _isLoading ? null : handlePay(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.kPrimaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
              : Text(
                  'Pay MUR ${_total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
        ),
      ),
    );
  }


  // Update the getters to use the local cart items
  double get _subtotal => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  double get _shipping => _subtotal > 50 ? 0.0 : 5.99;
  double get _total => _subtotal + _shipping;

  Future<void> _processCheckout(String stripeToken,) async {


    try {
      // Process payment with updated cart items
      final paymentResult = await _paymentService.processCheckoutPayment(

        shippingInfo: {
          'street': _addressController.text,
          'city': _cityController.text,
          'postal_code': _zipCodeController.text,
          'country': _countryCode.text,
        },
        stripeToken: stripeToken
      );

      if (paymentResult.success! ==true) {
        // If any items were removed, we should also remove them from the cart
        final currentCartItems = _shopController.cartService.cart.value.items;
        final itemsToRemove = currentCartItems.where((cartItem) =>
        !_cartItems.any((updatedItem) => updatedItem.productId == cartItem.productId));

        for (var item in itemsToRemove) {
          _shopController.removeItemFromCart(item.productId);
        }

        Get.snackbar(
          'Success',
          'Order placed successfully! Go Check your Order Details',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        // Get.find<CartService>().init();
        //
        // Get.offAllNamed(AppRoutes.mainScreen);

        Get.offAll(() => OrderConfirmationScreen(
          orderId: paymentResult.data!.id.toString() ?? 'Unknown',
          totalAmount: _total,
        ));
      } else {
        Get.snackbar(
          'Payment Failed',
          'Payment processing failed',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Checkout failed: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
  void onCreditCardModelChange(CreditCardModel data) {
    setState(() {
      cardNumber = data.cardNumber;
      expiryDate = data.expiryDate;
      cardHolderName = data.cardHolderName;
      cvvCode = data.cvvCode;
      isCvvFocused = data.isCvvFocused;
    });

    stripePaymentController.isCardComplete.value =
        _cardFormkey.currentState?.validate() ?? false;
  }

  Future<void> handlePay(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    if (!stripePaymentController.isCardComplete.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete card details")),
      );
      return;
    }
    setState(() => _isLoading = true);

    try {
      // parse expiry MM/YY or MM/YYYY
      final parts = expiryDate.split('/');
      if (parts.length != 2) {
        throw "Invalid expiry format";
      }
      final expMonth = int.tryParse(parts[0].trim()) ?? 0;
      var expYear = int.tryParse(parts[1].trim()) ?? 0;
      if (expYear < 100) expYear += 2000; // convert YY -> YYYY when needed

      final cleanNumber = cardNumber.replaceAll(' ', '');

      // Debug prints (safe-ish: don't keep full number in prod logs)
      debugPrint("🔎 Card Details before tokenization:");
      debugPrint("   Number(last4): ${cleanNumber.length >= 4 ? cleanNumber.substring(cleanNumber.length - 4) : cleanNumber}");
      debugPrint("   Expiry: $expMonth/$expYear");
      debugPrint("   CVC length: ${cvvCode.length}");


      // Call controller - pass raw fields (controller will call dangerouslyUpdateCardDetails internally)
      final ok = await createStripeTokenAndSendToBackend(
        context: context,
        total: "2000",
        // widget.bookingData.data!.totalCost.toString(),
        id: "1",
        // widget.bookingData.data!.id.toString(),
        cardNumber: cleanNumber,
        expMonth: expMonth,
        expYear: expYear,
        cvc: cvvCode,
        cardHolderName: cardHolderName,
      );

      if (ok) {
        debugPrint("✅ Payment success");

      } else {
        debugPrint("❌ Payment failed");
        setState(() => _isLoading = false);

      }
    } catch (e, s) {
      debugPrint("❌ _handlePay exception: $e\n$s");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment failed: $e")));
      setState(() => _isLoading = false);

    }
  }
  Future<bool> createStripeTokenAndSendToBackend({
    required BuildContext context,
    required String total,
    required String id,
    // Either provide raw card fields OR a bound CardFormEditController
    String? cardNumber,
    int? expMonth,
    int? expYear,
    String? cvc,
    CardFormEditController? cardController,
    String? cardHolderName,
  }) async
  {
    try {

      // Validate input
      if ((cardNumber == null || cvc == null || expMonth == null || expYear == null)
          && cardController == null) {
        debugPrint("❌ No card data provided (neither raw fields nor cardController).");
        setState(() => _isLoading = false);

        return false;
      }

      // If raw fields given -> use dangerouslyUpdateCardDetails (PCI: your responsibility)
      if (cardNumber != null && cvc != null && expMonth != null && expYear != null) {
        // Normalize 2-digit year -> 4-digit (e.g. 25 -> 2025)
        final normalizedYear = (expYear < 100) ? (2000 + expYear) : expYear;

        final cardDetails = CardDetails(
          number: cardNumber,
          cvc: cvc,
          expirationMonth: expMonth,
          expirationYear: normalizedYear,
        );

        // DEBUG: print what we will send (be careful not to keep this in production)
        debugPrint("🔐 dangerouslyUpdateCardDetails with:");
        debugPrint("   number: ${cardNumber.replaceAll(RegExp(r'.(?=.{4})'), '*')}");
        debugPrint("   expiry: $expMonth/$normalizedYear");
        debugPrint("   cvc length: ${cvc.length}");

        // Update internal Stripe card details (this is the supported way to programmatically set card data)
        await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);
      } else if (cardController != null) {
        // Bound controller path: check completeness
        final details = cardController.details;
        if (details == null || details.complete != true) {
          debugPrint("❌ cardController.details is null or not complete.");
          return false;
        }
        debugPrint("ℹ️ Using bound CardFormField data (cardController.details.complete == true)");
        // No further action needed: native form/controller holds the data Stripe will use when creating token
      }

      // Create the token. This reads the internal card details (either from the hidden CardFormField
      // or from dangerouslyUpdateCardDetails above).
      final tokenData = await Stripe.instance.createToken(
        const CreateTokenParams.card(params: CardTokenParams(type: TokenType.Card)),
      );


      final stripeToken = tokenData.id;
      debugPrint("✅ Stripe token created: $stripeToken");

      _processCheckout(stripeToken);
      return true;
    } catch (e, s) {
      String errorMessage = "Please insert valid card details";

      if (e is StripeException) {
        errorMessage = e.error.localizedMessage ?? e.error.message ?? errorMessage;
      } else {
        errorMessage = e.toString();
      }

      MySnackBar(title: "Error", message: errorMessage, isError: true);
      setState(() => _isLoading = false);
      debugPrint("❌ Stripe token error: $errorMessage");
      debugPrint("$s");
      return false;
    }
  }
}

// Add this helper widget to better diagnose image loading issues
class _NetworkImageWithDiagnostics extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const _NetworkImageWithDiagnostics({
    required this.imageUrl,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return const _PlaceholderImage();
    }

    return Image.network(
      imageUrl!,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        // Print error details for debugging
        print('Image loading failed for URL: $imageUrl');
        print('Error: $error');
        print('Stack trace: $stackTrace');
        return const _PlaceholderImage();
      },
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        Icons.shopping_bag_outlined,
        color: AppColors.kTextColorSecondary,
        size: 30,
      ),
    );
  }
}


