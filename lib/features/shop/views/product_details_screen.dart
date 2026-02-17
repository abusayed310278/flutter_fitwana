import 'dart:math';

import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../core/app_colors.dart';
import '../../../core/components/custom_image_picker.dart';
import '../controllers/shop_controller.dart';
import '../models/shop_models.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  final bool isGuest;

  ProductDetailsScreen({Key? key, required this.product,required this.isGuest}) : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final ShopController _shopController = Get.find<ShopController>();
  Product? _productDetails;
  @override
  void initState() {
    super.initState();

    // Set initial stockQty once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Perform the state update after the widget is fully built
      _shopController.stockQty[widget.product.id.toString()] = widget.product.stockQuantity;
    });

    _loadProductDetails();
  }

  Future<void> _loadProductDetails() async {
    final fullProduct = await _shopController.fetchProductById(widget.product.id);
    if (!mounted || fullProduct == null) return;
    setState(() {
      _productDetails = fullProduct;
    });
    _shopController.stockQty[fullProduct.id.toString()] = fullProduct.stockQuantity;
  }

  void _handleBack() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }
    if (Get.key.currentState?.canPop() == true) {
      Get.back(closeOverlays: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = _productDetails ?? widget.product;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.kTextColorPrimary),
            onPressed: _handleBack,
          ),
          title: const Text('Product Details', style: TextStyle(
              color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [
            Obx(() {
              return SizedBox(
                width: 48, // standard action button width

                child: Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined,
                          color: AppColors.kTextColorPrimary, size: 28),
                      onPressed: () {
                        if (widget.isGuest) {
                          _showGuestLoginDialog();
                          return;
                        }
                        // Navigate to checkout with current cart items
                        final cartItems = _shopController.cartService.cart.value
                            .items;
                        if (cartItems.isNotEmpty) {
                          Get.toNamed(AppRoutes.shoppingCart);
                        } else {
                          // If cart is empty, show a message
                          Get.snackbar(
                            'Empty Cart',
                            'Your cart is empty. Add some items to checkout.',
                            backgroundColor: AppColors.kPrimaryColor,
                            colorText: Colors.white,
                          );
                        }
                      },
                    ),


                    _shopController.cartService.cart.value.totalItems > 0
                        ? Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.kPrimaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Text(
                          '${ _shopController.cartService.cart.value
                              .totalItems}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                        :
                    const SizedBox.shrink()

                  ],
                ),
              );
            }),
            const SizedBox(width: 8),
          ],
        ),
        bottomNavigationBar: _buildAddToCartBar(product),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildProductImage(product),
                const SizedBox(height: 24),
                Obx(() {
                  return _buildProductInfo(product);
                }),
                const SizedBox(height: 24),
                _buildGridProductImage(product),
                const SizedBox(height: 24),
                _buildShortDescription(product),
                const SizedBox(height: 16),
                _buildDescription(product),
                if (product.specifications != null && product.specifications!.isNotEmpty)
                  _buildSpecifications(product),
                const SizedBox(height: 16),
                _buildReviews(product),
                const SizedBox(height: 32),
                // TODO: Implement recommendations
                // _buildRecommendations(),
                const SizedBox(height: 12),
              ],
            ),
          ),
          ),
        ),
    );
  }

  // --- WIDGET BUILDERS ---
  Widget _buildProductImage(Product product) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: product.mainImageUrl != null
          ? _NetworkImageWithDiagnostics(
        imageUrl: product.mainImageUrl!,
        width: double.infinity,
        height: Get.height / 100 * 50,
        fit: BoxFit.cover,
      )
          : _buildPlaceholderImage(),
    );
  }

  /// Build a placeholder image with a generic product icon
  Widget _buildPlaceholderImage() {
    return Container(
      height: Get.height / 100 * 50,
      width: double.infinity,
      color: AppColors.kBackgroundColor,
      child: Center(
        child: Icon(
          Icons.shopping_bag_outlined,
          color: AppColors.kTextColorSecondary,
          size: 60,
        ),
      ),
    );
  }

  Widget _buildProductInfo(Product product) {

    // print("Product id${product.id.toString()}");
    // print("stock Quantity${_shopController.stockQty[product.id.toString()]}");
    final categoryName = _shopController.categories
        .firstWhereOrNull((category) => category.id == product.categoryId)
        ?.name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Get category name from category ID
        Text(
          categoryName ?? 'Category ${product.categoryId}',
          style: const TextStyle(color: AppColors.kPrimaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 14),
        ),
        const SizedBox(height: 8),
        Text(
          product.name,
          style: const TextStyle(color: AppColors.kTextColorPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 24),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'MUR ${product.currentPrice.toStringAsFixed(2)}',
              style: const TextStyle(color: AppColors.kTextColorPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 22),
            ),
            if (product.isOnSale) ...[
              const SizedBox(width: 12),
              Text(
                'MUR ${product.price.toStringAsFixed(2)}',
                style: const TextStyle(color: AppColors.kTextColorSecondary,
                    decoration: TextDecoration.lineThrough,
                    fontSize: 16),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.kDiscountColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '-${((1 - product.currentPrice / product.price) * 100)
                      .toStringAsFixed(0)}%',
                  style: const TextStyle(color: AppColors.kDiscountColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        //here you have to create grid view in which product images will show as it can tap on them to show in full screen
        // Add rating system
        Row(
          children: [
            for (int i = 0; i < product.reviews.length; i++)
              const Icon(Icons.star, color: Colors.amber, size: 20),
            for (int i = product.reviews.length; i < 5; i++)
              const Icon(Icons.star_border, color: Colors.amber, size: 20),
            const SizedBox(width: 8),
            Text(
              "(${product.reviews.length} reviews)",
              style: const TextStyle(color: AppColors.kTextColorSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAddToCartBar(Product product) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    '${product.stockQuantity} in stock',
                    style: const TextStyle(
                      color: AppColors.kPrimaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Obx(() => _buildQuantitySelector(product)),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (widget.isGuest) {
                    _showGuestLoginDialog();
                    return;
                  }
                  final productId = product.id.toString();
                  int qtyToAdd = _shopController.selectedQuantities[productId] ?? 0;
                  final maxStock =
                      _shopController.stockQty[productId] ?? product.stockQuantity;

                  if (maxStock <= 0) {
                    Get.snackbar(
                      'Out of stock',
                      'This product is currently unavailable.',
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                    return;
                  }

                  // If user taps Add to Cart without selecting quantity, add one by default.
                  if (qtyToAdd <= 0) {
                    qtyToAdd = 1;
                    _shopController.selectedQuantities[productId] = 1;
                    _shopController.selectedQuantities.refresh();
                  }

                  final existingItem = _shopController.cartService.cart.value.items
                      .firstWhereOrNull((item) => item.productId.toString() == productId);
                  final existingQty = existingItem?.quantity ?? 0;

                  if (existingQty + qtyToAdd > maxStock) {
                    Get.snackbar(
                      'Stock limit',
                      'Only $maxStock item(s) available.',
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                    return;
                  }

                  _shopController.addProductToCart(
                    product,
                    qtyToAdd,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kPrimaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  widget.isGuest ? "Continue Login" : "Add to Cart",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _showGuestLoginDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          "Hey there!",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "You need to login to access this feature. Continue login to enjoy full shopping experience.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Get.toNamed(AppRoutes.login); // Navigate to login page
            },
            child: const Text("Continue Login"),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector(Product product) {
    if (widget.isGuest) {
      return const Text(
        "Login to select quantity",
        style: TextStyle(
          fontSize: 16,
          color: AppColors.kPrimaryColor,
          fontWeight: FontWeight.w600,
        ),
      );
    }
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            padding: EdgeInsets.zero,
            icon: const Icon(
                Icons.remove, color: AppColors.kTextColorSecondary),
            onPressed: () => _shopController.decreaseQty(product.id.toString()),
          ),
          Text('${_shopController.selectedQuantities[product.id.toString()] ??
              0}',
              style: const
              TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          IconButton(
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.add, color: AppColors.kPrimaryColor),
              onPressed: () =>
                  _shopController.increaseQty(
                      product.id.toString(), product.stockQuantity)
          ),
        ],
      ),
    );
  }

// ------------------------------
  Widget _buildDescription(Product product) {
    if (product.description == null || product.description!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Description',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.kTextColorPrimary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.description ?? '',
              style: const TextStyle(
                color: AppColors.kTextColorSecondary,
                height: 1.5,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------
  Widget _buildShortDescription(Product product) {
    if (product.shortDescription == null || product.shortDescription!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      color: Colors.white,
      elevation: 2,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: Get.width,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Short Description',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.kTextColorPrimary,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.shortDescription ?? '',
                style: const TextStyle(
                  color: AppColors.kTextColorSecondary,
                  height: 1.5,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------------
  Widget _buildSpecifications(Product product) {
    final List<MapEntry<String, String>> specs = [];

    if (product.productSpecifications != null &&
        product.productSpecifications!.isNotEmpty) {
      final sortedSpecs = List<ProductSpecification>.from(
          product.productSpecifications!)
        ..sort((a, b) =>
        int.tryParse(a.sortOrder.toString())
            ?.compareTo(int.tryParse(b.sortOrder.toString()) ?? 0) ??
            0);
      for (var spec in sortedSpecs) {
        specs.add(
            MapEntry(spec.key.toString().trim(), spec.value.toString().trim()));
      }
    } else if (product.specifications != null &&
        product.specifications!.isNotEmpty) {
      product.specifications!.forEach((key, value) {
        specs.add(MapEntry(key.toString().trim(), value.toString().trim()));
      });
    }

    if (specs.isEmpty) return const SizedBox.shrink();

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Specifications',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.kTextColorPrimary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            ...specs.map((spec) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(
                        spec.key,
                        style: const TextStyle(
                          color: AppColors.kTextColorPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 6,
                      child: Text(
                        spec.value,
                        style: const TextStyle(
                          color: AppColors.kTextColorSecondary,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

// ------------------------------
// CUSTOMER REVIEWS
// ------------------------------
Widget _buildReviews(Product product) {
  if (product.reviews.isEmpty) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Text(
            'No reviews yet.',
            style: TextStyle(
              color: AppColors.kTextColorSecondary,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  return Card(
    color: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Customer Reviews',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.kTextColorPrimary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) =>
            const Divider(height: 20, color: Colors.grey),
            itemCount: product.reviews.length,
            itemBuilder: (context, index) {
              final review = product.reviews[index];
              final user = review.user;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: user?.profilePhotoUrl != null
                        ? NetworkImage(user!.profilePhotoUrl!)
                        : const AssetImage('assets/images/default_avatar.png')
                    as ImageProvider,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? 'Anonymous',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.kTextColorPrimary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: List.generate(
                            5,
                                (starIndex) =>
                                Icon(
                                  starIndex < review.rating
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          review.comment ?? 'No comment provided.',
                          style: const TextStyle(
                            color: AppColors.kTextColorSecondary,
                            height: 1.4,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),


                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(mainAxisSize: MainAxisSize.min,
                        children: [
                          if (review.isVerified)
                            const Text(
                              'Verified',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          if (review.isVerified) const SizedBox(width: 8),
                          if (review.isApproved)
                            const Text(
                              'Approved',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Text(
                        '${review.createdAt.toLocal()}'.split(' ')[0],
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      // Show Review Status

                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    ),
  );
}
// ------------------------------
// Beautified Grid View for Product Images
// -----------------------------

Widget _buildGridProductImage(Product product) {
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 8.0,
      mainAxisSpacing: 8.0,
      childAspectRatio: 1.0,
    ),
    itemCount: product.images?.length ?? 0,
    itemBuilder: (context, index) {
      String imageUrl = product.images![index];
      // final isValid = isImageValid(imageUrl)?? false;

      return GestureDetector(
        onTap: () => Get.to(() => FullScreenImagePage(
            imageProvider: NetworkImage(product.images![index]))),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child:
            Image.network(
              product.images![index],
              fit: BoxFit.cover,
            )
        ),
      );
    },
  );
}


Widget _buildPlaceholderImage() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.kBackgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.image_not_supported, // Fallback icon for invalid image
            color: AppColors.kTextColorSecondary,
            size: 50,
          ),
        ),
      ),
    ),
  );
}
// ------------------------------
// Full-Screen Image Viewer with Animations
// ------------------------------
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
                ? loadingProgress.cumulativeBytesLoaded /
                loadingProgress.expectedTotalBytes!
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
    return Container(
      width: double.infinity,
      height: Get.height / 100 * 25,
      color: AppColors.kBackgroundColor,
      child: Center(
        child: Icon(
          Icons.shopping_bag_outlined,
          color: AppColors.kTextColorSecondary,
          size: 60,
        ),
      ),
    );
  }
}
