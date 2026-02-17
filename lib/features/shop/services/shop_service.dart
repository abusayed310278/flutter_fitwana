import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/shop_models.dart';

class ShopService {
  final ApiService _apiService = ApiService.instance;

  /// Get all categories
  Future<List<Category>> getCategories() async {
    try {
      final response = await _apiService.get<List<Category>>(
        ApiConstants.shopCategories,
        fromJson: (json) {
          print('ShopService.getCategories: Received JSON data: $json');
          if (json is List) {
            return json.map((item) => Category.fromJson(item as Map<String, dynamic>)).toList();
          } else {
            throw Exception('Unexpected JSON structure in categories response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      print('ShopService.getCategories error: $e');
      rethrow;
    }
  }

  /// Get all products
  Future<PaginatedProducts> getProducts({int page = 1}) async {
    try {
      final url = '${ApiConstants.shopProducts}?page=$page';
      print('Fetching all products: $url');

      final response = await _apiService.get<PaginatedProducts>(
        url,
        useFullJson: true,
        fromJson: (json) {
          print('ShopService.getProducts: Received JSON data: $json');

          if (json is Map<String, dynamic>) {
            if (json['success'] == true) {
              final data = json['data'];
              final pagination = json['pagination'];
              print('✅ Parsed ${data.length} products');

              // ✅ Send both to your model
              final paginated = PaginatedProducts.fromJson({
                'data': data,
                'pagination': pagination,
              });

              print('✅ Parsed ${paginated.data.length} products');
              print('✅ Pagination: Page ${paginated.pagination.currentPage} of ${paginated.pagination.lastPage}');
              return paginated;
            } else {
              throw Exception(json['message'] ?? 'Failed to fetch products');
            }
          } else {
            throw Exception('Unexpected JSON format: $json');
          }
        },

      );
      print("what is the response in here please tell me${response.data}");
      if (response.data != null) {
        print('Successfully loaded ${response.data!.data.length} products (all categories)');
        return response.data!;
      } else {
        print("what is the Exception${response.message}");
        throw Exception(response.message);
      }
    } catch (e) {
      print('ShopService.getProducts error: $e');
      rethrow;
    }
  }

  /// Get products by category
  Future<PaginatedProducts> getProductsByCategory(int categoryId, {int page = 1}) async {
    try {
      final url = '${ApiConstants.shopCategoryProducts.replaceFirst('{category}', categoryId.toString())}?page=$page';
      print('Fetching products by category: $url');
      
      final response = await _apiService.get<PaginatedProducts>(
        url,
        fromJson: (json) {
          print('ShopService.getProductsByCategory: Received JSON data: $json');
          if (json is Map<String, dynamic> && json.containsKey('data') && json.containsKey('pagination')) {
            // Standard API response format
            return PaginatedProducts.fromJson(json);
          } else if (json is Map<String, dynamic> && json.containsKey('success')) {
            // API response with success wrapper but different structure
            if (json['success'] == true && json['data'] != null) {
              final data = json['data'];
              final pagination = json['pagination'] ?? {
                'current_page': 1,
                'last_page': 1,
                'per_page': data is List ? data.length : 12,
                'total': data is List ? data.length : 0,
                'from': 1,
                'to': data is List ? data.length : 0,
                'has_more_pages': false,
              };
              return PaginatedProducts.fromJson({
                'data': data,
                'pagination': pagination,
              });
            } else {
              throw Exception(json['message'] ?? 'Failed to load products');
            }
          } else if (json is List) {
            // Direct array response (inconsistent API format)
            print('Warning: API returned direct array instead of standard response format');
            final pagination = {
              'current_page': 1,
              'last_page': 1,
              'per_page': json.length,
              'total': json.length,
              'from': 1,
              'to': json.length,
              'has_more_pages': false,
            };
            return PaginatedProducts.fromJson({
              'data': json,
              'pagination': pagination,
            });
          } else {
            throw Exception('Unexpected JSON structure in category products response data');
          }
        },
      );

      if (response.success && response.data != null) {
        print('Successfully loaded ${response.data!.data.length} products for category $categoryId');
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      print('ShopService.getProductsByCategory error: $e');
      rethrow;
    }
  }

  /// Get product by ID
  Future<Product> getProductById(int productId) async {
    try {
      final response = await _apiService.get<Product>(
        ApiConstants.shopProductDetail.replaceFirst('{product}', productId.toString()),
        fromJson: (json) {
          print('ShopService.getProductById: Received JSON data: $json');
          if (json is Map<String, dynamic>) {
            // The json here is already the 'data' field from the API response
            return Product.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in product detail response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      print('ShopService.getProductById error: $e');
      rethrow;
    }
  }

  /// Get category by ID
  Future<Category> getCategoryById(int categoryId) async {
    try {
      final response = await _apiService.get<Category>(
        ApiConstants.shopCategoryDetail.replaceFirst('{category}', categoryId.toString()),
        fromJson: (json) {
          print('ShopService.getCategoryById: Received JSON data: $json');
          if (json is Map<String, dynamic>) {
            // The json here is already the 'data' field from the API response
            return Category.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in category detail response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      print('ShopService.getCategoryById error: $e');
      rethrow;
    }
  }
}