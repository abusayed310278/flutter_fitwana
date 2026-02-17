// shop_screen.dart

import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/app_colors.dart';
import '../controllers/shop_controller.dart';
import '../models/shop_models.dart';
import './product_details_screen.dart';
import './shopping_cart_screen.dart';
import './checkout_screen.dart';

// --- CONSTANTS ---


class ShopScreen extends StatefulWidget {
  final bool isGuest;
  const ShopScreen(this.isGuest, {super.key});

  @override
  _ShopScreenState createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final ShopController _shopController = Get.put(ShopController());
  int _bannerIndex = 0;
  final PageController _bannerController = PageController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,


        title: Text('FitStore', style: const TextStyle(
            color: AppColors.kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
                Icons.search, color: AppColors.kTextColorPrimary, size: 28),
            onPressed: () {
              _showSearchDialog();
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined,
                    color: AppColors.kTextColorPrimary, size: 28),
                onPressed: () {
                  // Navigate directly to checkout page with cart items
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
              Obx(() {
                final cartItemCount = _shopController.cartService.cart.value
                    .totalItems;
                if (cartItemCount > 0) {
                  return Positioned(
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
                        '$cartItemCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (_shopController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 16),
              _buildBannerCarousel(),
              const SizedBox(height: 24),
              _buildCategoryFilters(),
              const SizedBox(height: 24),
              _buildProductGrid(),
              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }

  void _openProductDetails(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          product: product,
          isGuest: widget.isGuest,
        ),
      ),
    );
  }

  Widget _buildBannerCarousel() {

      print('Building product grid - ${_shopController.products.length} products');
      print('Selected category: ${_shopController.selectedCategory.value?.name ?? 'All'}');
      print('Is loading: ${_shopController.isLoading.value}');

      // ✅ Defensive check to avoid errors when product list is empty

      if (_shopController.products.isEmpty) {
        return  SizedBox(
          height: 150,
          child: Center(child: appText("No products Found")) ,
        );
      }

      return AspectRatio(
        aspectRatio: 16 / 7,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // ✅ PageView builder instead of List.generate (cleaner)
            PageView.builder(
              controller: _bannerController,
              onPageChanged: (index) {
                setState(() => _bannerIndex = index);
              },
              itemCount: _shopController.products.length, // ✅ dynamic count
              itemBuilder: (context, index) {
                final product = _shopController.products[index];
                return GestureDetector(
                  onTap: () {
                    _openProductDetails(product);

                  },
                  child: _buildBannerItem(
                    product.featuredImage?.toString() ?? '',
                    product.name?.toString() ?? '',
                  ),
                );
              },
            ),

            // ✅ Dots indicator uses the actual number of products
            Positioned(
              bottom: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _shopController.products.length,
                      (index) => _buildIndicator(index == _bannerIndex),
                ),
              ),
            ),
          ],
        ),
      );

  }


  Widget _buildBannerItem(String imagePath, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.appColor,
        image: DecorationImage(image: NetworkImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.center,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.kPrimaryColor : AppColors.kLightGreyColor,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return SizedBox(
      height: 40,
      child: Obx(() {
        // Add "All" category at the beginning
        final categories = [null, ..._shopController.categories];
        print('Building category filters - ${categories.length} categories');

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            final isSelected = category?.id ==
                _shopController.selectedCategory.value?.id;
            print('Category item - index: $index, name: ${category?.name ??
                'All'}, selected: $isSelected');

            return GestureDetector(
              onTap: () {
                print('Tapped on category: ${category?.name ??
                    'All'} (ID: ${category?.id ?? 'null'})');
                _shopController.selectCategory(category);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.kPrimaryColor : AppColors
                      .kBackgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    category?.name ?? 'All',
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors
                          .kTextColorPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildProductGrid() {

      print('Building product grid - ${_shopController.products.length} products');
      print('Selected category: ${_shopController.selectedCategory.value?.name ?? 'All'}');
      print('Is loading: ${_shopController.isLoading.value}');

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemCount: _shopController.products.length,
        itemBuilder: (context, index) {
          final product = _shopController.products[index];
          print('Building product card - index: $index, name: ${product.name}');

          return _ProductCard(
            product: product,
            onTap: () {
              // Navigate to product details screen with product ID
              // _shopController.loadProductById(product.id);
              _openProductDetails(product);
            },
          );
        },
      );

  }

  void _showSearchDialog() {
    _searchController.clear();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Search Products'),
          content: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Enter product name...',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              Navigator.of(context).pop();
              // Perform search
              final results = _shopController.searchProducts(value);
              // For now, we'll just show a snackbar with the count
              Get.snackbar(
                'Search Results',
                'Found ${results.length} products',
                backgroundColor: AppColors.kPrimaryColor,
                colorText: Colors.white,
              );
              // TODO: Implement a proper search results screen
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform search
                final results = _shopController.searchProducts(
                    _searchController.text);
                // For now, we'll just show a snackbar with the count
                Get.snackbar(
                  'Search Results',
                  'Found ${results.length} products',
                  backgroundColor: AppColors.kPrimaryColor,
                  colorText: Colors.white,
                );
                // TODO: Implement a proper search results screen
              },
              child: const Text('Search'),
            ),
          ],
        );
      },
    );
  }
}

// --- Custom Product Card Widget ---

class _ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const _ProductCard({
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.kBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: context.height / 100 * 15,
              // fixed height for image area
              width: double.infinity,
              // expand horizontally
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: product.mainImageUrl != null
                        ? _NetworkImageWithDiagnostics(
                      imageUrl: product.mainImageUrl!,
                      // imageUrl: "https://picsum.photos/seed/picsum/200/300",
                      width: double.infinity,
                      height: 180,
                      // fixed height
                      fit: BoxFit.cover, // fill nicely
                    )
                        : _buildPlaceholderImage(),
                  ),
                  if (product.isFeatured)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                            'Featured',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            )
                        ),
                      ),
                    ),
                  if (product.isOnSale)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.local_offer, color: Colors
                            .white, size: 16),
                      ),
                    ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.kPrimaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add, color: AppColors.white,
                            size: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.kTextColorPrimary,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Align(
                 alignment: Alignment.centerLeft,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MUR ${product.currentPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.kTextColorPrimary,
                            fontSize: 16,
                          ),
                        ),
                        if (product.isOnSale) ...[
                          const SizedBox(width: 8),
                          Text(
                            'MUR ${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: AppColors.kTextColorSecondary,
                              decoration: TextDecoration.lineThrough,
                              fontSize: 16,

                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build a placeholder image with a generic product icon
  Widget _buildPlaceholderImage() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.kBackgroundColor,
      child: Center(
        child: Icon(
          Icons.shopping_bag_outlined,
          color: AppColors.kTextColorSecondary,
          size: 40,
        ),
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
                ? loadingProgress.cumulativeBytesLoaded /
                loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        // Print error details for debugging
        // print('Image loading failed for URL: $imageUrl');
        print('Error: $error');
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
      height: double.infinity,
      color: AppColors.kBackgroundColor,
      child: Center(
        child: Icon(
          Icons.shopping_bag_outlined,
          color: AppColors.kTextColorSecondary,
          size: 40,
        ),
      ),
    );
  }
}
