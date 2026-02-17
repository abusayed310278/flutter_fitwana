import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/shop_service.dart';
import '../services/cart_service.dart';
import '../models/shop_models.dart';
import '../models/cart_model.dart';
import 'package:collection/collection.dart';

class ShopController extends GetxController {
  final ShopService _shopService = ShopService();
  final CartService cartService = Get.find<CartService>();
  RxMap<String, int> selectedQuantities = <String, int>{}.obs;
  RxMap<String, int> stockQty = <String, int>{}.obs;

  // Observable variables
  final isLoading = false.obs;
  final isProductLoading = false.obs;
  final categories = <Category>[].obs;
  final products = <Product>[].obs;
  final selectedCategory = Rxn<Category>();
  final pagination = Rxn<Pagination>();
  final selectedCartResponse = Rxn<CartResponse>();

  @override
  void onInit() {
    super.onInit();

    // Initialize cartService when the controller is created
    cartService.init();
    loadCategories();
    loadProducts();
  }

  /// Load all categories
  Future<void> loadCategories() async {
    try {
      isLoading.value = true;
      final categoryList = await _shopService.getCategories();
      categories.assignAll(categoryList);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load categories: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load products (all or by category)
  Future<void> loadProducts({int page = 1, int? categoryId}) async {
    try {
      isLoading.value = true;
      print('Loading products - page: $page, categoryId: $categoryId');
      
      if (categoryId != null) {
        final paginatedProducts = await _shopService.getProductsByCategory(categoryId, page: page);
        print('Loaded ${paginatedProducts.data.length} products for category $categoryId');
        for (var product in paginatedProducts.data) {
          print('Product ${product.id}: ${product.name}, featuredImage: ${product.featuredImage}, mainImageUrl: ${product.mainImageUrl}');
        }
        if (page == 1) {
          products.assignAll(paginatedProducts.data);
        } else {
          products.addAll(paginatedProducts.data);
        }
        pagination.value = paginatedProducts.pagination;
      } else {
        final paginatedProducts = await _shopService.getProducts(page: page);
        print('Loaded ${paginatedProducts.data.length} products (all categories)');
        for (var product in paginatedProducts.data) {
          print('Product ${product.id}: ${product.name}, featuredImage: ${product.featuredImage}, mainImageUrl: ${product.mainImageUrl}');
        }
        if (page == 1) {
          products.assignAll(paginatedProducts.data);
        } else {
          products.addAll(paginatedProducts.data);
        }
        pagination.value = paginatedProducts.pagination;
      }
      print('Total products in controller: ${products.length}');
    } catch (e, stackTrace) {
      print('ShopController.loadProducts error: $e');
      print('Stack trace: $stackTrace');
      Get.snackbar(
        'Error',
        'Failed to load products: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load product by ID
  // Future<void> loadProductById(int productId) async {
  //   try {
  //     isProductLoading.value = true;
  //     final product = await _shopService.getProductById(productId);
  //     print('Loaded product ${product.id}: ${product.name}, featuredImage: ${product.featuredImage}, mainImageUrl: ${product.mainImageUrl}');
  //     selectedProduct.value = product;
  //   } catch (e) {
  //     Get.snackbar(
  //       'Error',
  //       'Failed to load product: ${e.toString()}',
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   } finally {
  //     isProductLoading.value = false;
  //   }
  // }

  /// Fetch full product details by ID
  Future<Product?> fetchProductById(int productId) async {
    try {
      isProductLoading.value = true;
      final product = await _shopService.getProductById(productId);
      print('Loaded product details ${product.id}: ${product.name}');
      return product;
    } catch (e) {
      print('Failed to load product details for $productId: $e');
      return null;
    } finally {
      isProductLoading.value = false;
    }
  }

  /// Select a category
  void selectCategory(Category? category) {
    selectedCategory.value = category;
    print('Selected category: ${category?.name ?? 'All'} (ID: ${category?.id ?? 'null'})');
    
    // Load products for the selected category
    if (category != null) {
      print('Loading products for category ID: ${category.id}');
      loadProducts( page: 1,categoryId: category.id); // Reset to first page when selecting category
    } else {
      print('Loading all products');
      // Load all products if no category is selected
      loadProducts(page: 1); // Reset to first page when selecting "All"
    }
  }

  /// Load more products (pagination)
  void loadMoreProducts() {
    if (pagination.value != null && pagination.value!.hasMorePages) {
      final nextPage = pagination.value!.currentPage + 1;
      final categoryId = selectedCategory.value?.id;
      loadProducts(page: nextPage, categoryId: categoryId);
    }
  }

  /// Add product to cart
  Future<void> addProductToCart(Product product, int quantity) async {
    try {
      print('Adding product to cart: ${product.name}, imageUrl: ${product.mainImageUrl}');
      final cartItem = CartItem(
        productId: product.id,
        name: product.name,
        price: product.salePrice==null?product.price:product.salePrice!,
        salePrice: product.salePrice==null?product.price:product.salePrice!,
        quantity: quantity,
        imageUrl: product.mainImageUrl,
        sku: product.sku,
      );

      final success = await cartService.addItem(cartItem);
      if (success) {
        Get.snackbar(
          'Success',
          '${product.name} added to cart',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        throw Exception('Failed to add product to cart');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add product to cart: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Update item quantity in cart
  Future<void> updateItemQuantity(int productId, int quantity) async {
    try {
      final success = await cartService.updateItemQuantity(productId, quantity);
      if (!success) {
        throw Exception('Failed to update item quantity');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update item quantity: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Remove item from cart
  Future<void> removeItemFromCart(int productId) async {
    print("what is cart id${productId}");
    try {
      final success = await cartService.removeItem(productId);
      if (!success) {
        throw Exception('Failed to remove item from cart');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to remove item from cart: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Clear entire cart
  Future<void> clearCart() async {
    try {
      final success = await cartService.clearCart();
      if (!success) {
        throw Exception('Failed to clear cart');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to clear cart: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Get products by category ID
  List<Product> getProductsByCategoryId(int categoryId) {
    return products.where((product) => product.categoryId == categoryId).toList();
  }

  /// Get featured products
  List<Product> get featuredProducts {
    return products.where((product) => product.isFeatured).toList();
  }

  /// Get products on sale
  List<Product> get productsOnSale {
    return products.where((product) => product.isOnSale).toList();
  }

  /// Search products by name
  List<Product> searchProducts(String query) {
    if (query.isEmpty) return products;
    return products.where((product) => 
      product.name.toLowerCase().contains(query.toLowerCase()) ||
      product.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  /// Filter products by price range
  List<Product> filterProductsByPrice(double minPrice, double maxPrice) {
    return products.where((product) => 
      product.currentPrice >= minPrice && product.currentPrice <= maxPrice
    ).toList();
  }

  void increaseQty(String id,int totalStock ) {
    final currentQty = selectedQuantities[id] ?? 0;
    final maxStock = stockQty[id] ?? totalStock;

    if (maxStock <= 0) return;
    if (currentQty >= maxStock) return;

    selectedQuantities[id] = currentQty + 1;
    selectedQuantities.refresh();
  }

  void decreaseQty(String id) {
    final currentQty = selectedQuantities[id] ?? 0;

    if (currentQty <= 0) return;

    final newQty = currentQty - 1;
    if (newQty == 0) {
      selectedQuantities.remove(id);
    } else {
      selectedQuantities[id] = newQty;
    }
    selectedQuantities.refresh();
  }
}
