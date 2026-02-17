import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/messaging/model/message_list_model.dart';

class ClientChatListController extends GetxController {
  final StorageService storageService = StorageService.instance;
  final HttpNetworkService httpNetworkService = HttpNetworkService();

  var isLoading = false.obs;
  var messageListModel = MessageListModel().obs;

  @override
  void onInit() {
    super.onInit();
    fetchClientMessageList();
  }

  Future<void> fetchClientMessageList() async {
    final token = storageService.getAuthToken();
    isLoading.value = true;

    try {
      final url =
          '${ApiConstants.baseUrl}${ApiConstants.customerMessageList}';

      final response = await httpNetworkService.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
      );
      messageListModel.value = MessageListModel.fromJson(response);
      print(messageListModel.value);
    } catch (e, s) {
      debugPrint('Fetch Client Message Error: $e');
      debugPrintStack(stackTrace: s);
    } finally {
      isLoading.value = false;
    }
  }
}
