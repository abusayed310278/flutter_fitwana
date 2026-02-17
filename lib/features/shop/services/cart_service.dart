import 'package:fitwnata_app/features/shop/models/shop_models.dart';
import 'package:get/get.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/cart_model.dart';

class CartService extends GetxService {
  final ApiService _apiService = ApiService.instance;
  final cart = Cart(items: [], createdAt: DateTime.now(), updatedAt: DateTime.now()).obs;

  static CartService get instance => Get.find();

  Future<CartService> init() async {
    // Load cart from API or local storage
    await _loadCart();
    return this;
  }

  /// Load cart from API
  Future<void> _loadCart() async {
    try {
      final response = await _apiService.get<Cart>(
        ApiConstants.shopCart,
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            print("is this being loaded${json}");
            return Cart.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in cart response data');
          }
        },
      );
      print("is this reponse prints${ response.data}");
      if ( response.data != null) {
        cart.value = response.data!;
        print("kasjdlasjdkl ${cart.value.items[0].productId}");
        print("kasjdlasjdkl ${cart.value.items[0].salePrice}");
        print("kasjdlasjdkl ${cart.value.items[0].name}");
      }
    } catch (e) {
      print('CartService._loadCart error: $e');
      // Initialize with empty cart if API fails
      cart.value = Cart(items: [], createdAt: DateTime.now(), updatedAt: DateTime.now());
    }
  }

  /// Save cart to API
  Future<void> _saveCart(String productId,String quantity,index) async {

    //       cart.value = cart.value.copyWith();
    try {
      final response = await _apiService.post<CartData>(
        ApiConstants.shopCartAdd,
        data: {"product_id": productId,"quantity":quantity},
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return CartData.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in cart response data');
          }
        },
      );
      if (response.success && response.data != null) {

        _loadCart();
      }
    } catch (e) {
      print('CartService._loadCart error: $e');
      // Initialize with empty cart if API fails
      cart.value = Cart(items: [], createdAt: DateTime.now(), updatedAt: DateTime.now());
    }
    try {
      // In a real implementation, you would call the API to save the cart
      // For now, we'll just update the updatedAt timestamp
    } catch (e) {
      print('CartService._saveCart error: $e');
    }
  }
  Future<void> _removeCart(String productId) async {

    //       cart.value = cart.value.copyWith();
    print("asjhdjkajslk${productId}");
    try {
      final response = await _apiService.delete<Cart>(
        ApiConstants.shopRemoveItem+productId,
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return Cart.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in cart response data');
          }
        },
      );

      if (response.success && response.data != null) {

      }
    } catch (e) {
      print('CartService._loadCart error: $e');
      // Initialize with empty cart if API fails
      cart.value = Cart(items: [], createdAt: DateTime.now(), updatedAt: DateTime.now());
    }
    try {
      // In a real implementation, you would call the API to save the cart
      // For now, we'll just update the updatedAt timestamp
    } catch (e) {
      print('CartService._saveCart error: $e');
    }
  }

  /// Add item to cart
  Future<bool> addItem(CartItem item) async {
    try {
      // For now, we'll just update the local cart
      // In a real implementation, you would call the API
      final existingItemIndex = cart.value.items.indexWhere((i) => i.productId.toString() == item.productId.toString());
      
      if (existingItemIndex >= 0) {
        // Update quantity if item already exists
        final updatedItems = List<CartItem>.from(cart.value.items);
        final existingItem = updatedItems[existingItemIndex];
        updatedItems[existingItemIndex] = existingItem.copyWith(quantity: existingItem.quantity + item.quantity);
        cart.value = cart.value.copyWith(items: updatedItems);
      } else {
        // Add new item
        final updatedItems = List<CartItem>.from(cart.value.items)..add(item);
        cart.value = cart.value.copyWith(items: updatedItems);
      }
      
      // Save cart to API
      await _saveCart(item.productId.toString(),item.quantity.toString(),existingItemIndex);
      
      return true;
    } catch (e) {
      print('CartService.addItem error: $e');
      return false;
    }
  }

  /// Update item quantity in cart
  Future<bool> updateItemQuantity(int productId, int quantity) async {
    try {
      final updatedItems = List<CartItem>.from(cart.value.items);
      final index = updatedItems.indexWhere((item) => item.productId == productId);

      if (index >= 0) {
        if (quantity <= 0) {
          // Remove item if quantity is 0 or less
          updatedItems.removeAt(index);
        } else {
          try {
            final response = await _apiService.post<Cart>(
              ApiConstants.shopCart+"/${updatedItems[index].cartId}/update",
              data: {"quantity":quantity},
              fromJson: (json) {
                if (json is Map<String, dynamic>) {
                  return Cart.fromJson(json);
                } else {
                  throw Exception('Unexpected JSON structure in cart response data');
                }
              },
            );
            if (response.success && response.data != null) {

              updatedItems[index] = updatedItems[index].copyWith(quantity: quantity);
              cart.value = cart.value.copyWith(items: updatedItems);

            }
          } catch (e) {
            print('CartService._loadCart error: $e');
            updatedItems[index] = updatedItems[index].copyWith(quantity: quantity);
            cart.value = cart.value.copyWith(items: updatedItems);
          }
        }

        // Save cart to API

        return true;
      }

      return false;
    } catch (e) {
      print('CartService.updateItemQuantity error: $e');
      return false;
    }
  }


  /// Remove item from cart
  Future<bool> removeItem(int productId) async {
    try {
      final updatedItems = List<CartItem>.from(cart.value.items);
      final index = updatedItems.indexWhere((item) {
        return item.cartId.toString() == productId.toString();
      });
      print('index${index}');
      if (index >= 0) {
        print("do i get here");
        await _removeCart(productId.toString());

        updatedItems.removeAt(index);
        cart.value = cart.value.copyWith(items: updatedItems);

        // Save cart to API

        return true;
      }

      return false;
    } catch (e) {
      print('CartService.removeItem error: $e');
      return false;
    }
  }

  /// Clear cart
  Future<bool> clearCart() async {
    try {
      cart.value = cart.value.copyWith(items: []);
      
      // Save cart to API

      return true;
    } catch (e) {
      print('CartService.clearCart error: $e');
      return false;
    }
  }

  /// Get cart total items
  int get totalItems => cart.value.totalItems;

  /// Get cart subtotal
  double get subtotal => cart.value.subtotal;

  /// Get cart total
  double get total => cart.value.total;
}