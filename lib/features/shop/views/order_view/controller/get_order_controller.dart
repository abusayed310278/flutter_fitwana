import 'package:dio/dio.dart';
import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/services/api_service.dart';
import 'package:fitwnata_app/features/shop/views/order_view/model/get_order_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/network/http_network_service.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class GetOrderController extends GetxController {
  var orders = <GetOrderData>[].obs;
  var isLoading = false.obs;
  var currentPage = 1.obs;
  var hasMorePages = true.obs;
  HttpNetworkServiceOLD httpNetworkServiceOld = HttpNetworkServiceOLD();
  HttpNetworkService httpNetworkService = HttpNetworkService();
  final ScrollController scrollController = ScrollController();
  final StorageService _storageService = StorageService.instance;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();

    // setup infinite scroll listener
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent &&
          !isLoading.value &&
          hasMorePages.value) {
        fetchOrders();
      }
    });
  }



  Future<GetOrderModel?> fetchOrders() async {
    if (!hasMorePages.value) return null;

    try {
      isLoading.value = true;
      print("🔄 Fetching orders... Page: ${currentPage.value}");

      final token = await StorageService.instance.getAuthToken(); // 👈 get token

      final dio = Dio();
      final response = await dio.get(
        "https://fitw.devdioxide.com/api/v1/shop/orders",
        queryParameters: {"page": currentPage.value},
        options: Options(headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token", // 👈 add token
        }),
      );

      print("✅ Raw API Response: ${response.data}");

      if (response.statusCode == 200 && response.data["success"] == true) {
        final model = GetOrderModel.fromJson(response.data);

        print("📦 Orders fetched: ${model.data?.length ?? 0}");
        print("📑 Pagination -> Current: ${model.pagination?.currentPage}, "
            "Has More: ${model.pagination?.hasMorePages}");

        if (model.data != null) {
          for (var order in model.data!) {
            print("➡️ Order Number: ${order.orderNumber}, "
                "Total: ${order.totalAmount}, "
                "Status: ${order.status}, "
                "Items: ${order.items?.length ?? 0}");
          }
          orders.addAll(model.data!);
        }

        currentPage.value = (model.pagination?.currentPage ?? 1) + 1;
        hasMorePages.value = model.pagination?.hasMorePages ?? false;

        return model;
      }
    } catch (e) {
      print("❌ Error fetching orders: $e");
    } finally {
      isLoading.value = false;
    }

    return null;
  }

  Future<bool> sendReview(data) async{
    final String  token =_storageService.getAuthToken()??"";
print("token${token}");
    try{
  isLoading.value = true;
  var response = await httpNetworkService.post(ApiConstants.baseUrl+ApiConstants.shopReviews,body: data,
  showSnackbarOnError: true,
  headers: {
    "Accept": "application/json",
    "Authorization" :"Bearer $token"
  }
  );
print('response${response}');
  final status=   response["status"];
  final message=   response["message"];
  if(status==true){
    isLoading.value = false;

    return true;
  }else{

    MySnackBar(title: "Error", message: message.toString(), isError: true);
    isLoading.value = false;

    return false;
  }
}catch(e,s){
  isLoading.value = false;
print(e);
print(s);
  return false;
}

  }


}
