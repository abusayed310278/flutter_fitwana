import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/app_colors.dart';
import '../controllers/shop_controller.dart';
import '../models/cart_model.dart';
import 'checkout_screen.dart'; // Import CheckoutScreen

// --- CONSTANTS ---


class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({Key? key}) : super(key: key);

  @override
  _ShoppingCartScreenState createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final ShopController _shopController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.kTextColorPrimary),
          onPressed: () => Get.back(),
        ),
        title: const Text('Shopping Cart', style: TextStyle(color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Obx(() {
        final cart = _shopController.cartService.cart.value;
        
        if (cart.items.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 64, color: AppColors.kTextColorSecondary),
                SizedBox(height: 16),
                Text('Your cart is empty', style: TextStyle(fontSize: 18, color: AppColors.kTextColorPrimary)),
                SizedBox(height: 8),
                Text('Add some products to your cart', style: TextStyle(color: AppColors.kTextColorSecondary)),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return _buildCartItem(item);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _buildOrderSummaryRow('Subtotal', 'MUR ${cart.subtotal.toStringAsFixed(2)}'),
                  // _buildOrderSummaryRow('Shipping','MUR ${cart.shipping.toStringAsFixed(2)}'),
                  const Divider(height: 32),
                  _buildOrderSummaryRow('Total', 'MUR ${cart.total.toStringAsFixed(2)}', isTotal: true),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate to checkout with cart items
                        _navigateToCheckout(cart.items);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.kPrimaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Proceed to Checkout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  /// Navigate to checkout screen with cart items
  void _navigateToCheckout(List<CartItem> cartItems) {
    // Navigate to checkout screen with the cart items directly
    Get.to(() => CheckoutScreen(cartItems: cartItems));
  }

  Widget _buildCartItem(CartItem item) {
    print("what is the sale price${item.salePrice}");
    print("what is the sale price${item.name}");
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
                 onTap: (){
                   _removeItemFromCart(item);

                 },
                child: Icon(Icons.cancel_outlined,color: AppColors.iconColor,)),
          ),
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.kBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: item.imageUrl != null
                    ? _NetworkImageWithDiagnostics(
                        imageUrl: item.imageUrl!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      )
                    : _buildPlaceholderImage(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.black),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.salePrice==0.0?item.price.toStringAsFixed(2):
                      item.salePrice!.toStringAsFixed(2),
                      style: const TextStyle(color: AppColors.kPrimaryColor, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16, color: AppColors.kTextColorSecondary),
                                onPressed: () {
                                  // Decrease quantity
                                  _decreaseItemQuantity(item);
                                },
                              ),
                              Text('${item.quantity}', style: const TextStyle(fontSize: 14)),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16, color: AppColors.kPrimaryColor),
                                onPressed: () {
                                  // Increase quantity
                                  _increaseItemQuantity(item);
                                },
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
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Update item quantity in cart
  void _increaseItemQuantity(CartItem item) {
    final stockQty = _shopController.stockQty[item.productId.toString()] ?? 0;
    print(item.productId.toString());
    final newQuantity = item.quantity + 1;

    if (newQuantity > stockQty) {
      // 🚫 Block if exceeds stock
      print('Reached stock limit: $stockQty');
      // You can show a snackbar instead of print
      // Get.snackbar('Stock Limit', 'Only $stockQty items available',
      //     backgroundColor: Colors.red, colorText: Colors.white);
    } else {
      // ✅ Safe update
      _shopController.updateItemQuantity(item.productId, newQuantity);
    }
  }
  void _decreaseItemQuantity(CartItem item) {
    final newQuantity = item.quantity - 1;

    if (newQuantity <= 0) {
      // Remove item from cart
      _removeItemFromCart(item);
    } else {
      // Update item quantity (always allowed)
      _shopController.updateItemQuantity(item.productId, newQuantity);
    }
  }
  /// Remove item from cart
  void _removeItemFromCart(CartItem item) {
    print("what is cart id while removing${item.cartId}");
    _shopController.removeItemFromCart(item.cartId!);
    Get.snackbar(
      'Removed',
      '${item.name} removed from cart',
      backgroundColor: AppColors.kPrimaryColor,
      colorText: Colors.white,
    );
  }

  /// Build a placeholder image with a generic product icon
  Widget _buildPlaceholderImage() {
    return Center(
      child: Icon(
        Icons.shopping_bag_outlined,
        color: AppColors.kTextColorSecondary,
        size: 30,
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