import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:fitwnata_app/features/messaging/model/message_list_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class MessageController extends GetxController {
  final HttpNetworkService httpNetworkService = HttpNetworkService();
  final StorageService storageService = StorageService.instance;

  Rx<MessageListModel> messageListModel = MessageListModel().obs;
  RxBool isLoading = false.obs;
  RxBool isSending = false.obs;

  RxBool isCoach = false.obs;
  RxString userId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    isCoach.value = args['isCoach'] ?? false;
    userId.value = args['user_id']?.toString() ?? '';
    fetchMessageListAPI();
  }

  /// ✅ Fetch messages (role-based)
  Future<void> fetchMessageListAPI() async {
    final token = storageService.getAuthToken();
    isLoading.value = true;

    try {
      final url = isCoach.value
          ? '${ApiConstants.baseUrl}${ApiConstants.coachMessageList}'
          : '${ApiConstants.baseUrl}${ApiConstants.customerMessageList}';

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
    } catch (e, s) {
      debugPrint('Fetch Message Error: $e');
      debugPrintStack(stackTrace: s);
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Send message with correct user mapping (coach ↔ customer)
  Future<void> sendMessageAPI({
    required String message,
    File? attachment,
  }) async {
    final token = storageService.getAuthToken();
    isSending.value = true;

    try {
      final url = isCoach.value
          ? '${ApiConstants.baseUrl}${ApiConstants.coachMessageSend}'
          : '${ApiConstants.baseUrl}${ApiConstants.customerMessageSend}';

      final request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll({'Authorization': 'Bearer $token'});
      request.fields['message'] = message;

      // 🧩 Find chat for current user if exists
      final existingChat = messageListModel.value.data?.firstWhereOrNull((chat) {
        if (isCoach.value) {
          return chat.customerId == userId.value;
        } else {
          return chat.coachId == userId.value;
        }
      });

      // 🧠 Attach chat_id if chat already exists
      if (existingChat != null && existingChat.id != null) {
        request.fields['chat_id'] = existingChat.id.toString();
      }

      // 🧠 Include opposite party id (for new chat initiation)
      if (isCoach.value) {
        request.fields['customer_id'] = userId.value;
      } else {
        request.fields['coach_id'] = userId.value;
      }

      // 📎 Attachment
      if (attachment != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'attachment',
          attachment.path,
        ));
      }

      print("➡️ Sending Message Fields: ${request.fields}");

      // 🔄 Send request
      final response = await httpNetworkService.uploadMultipartRequest(
        url,
        headers: {'Authorization': 'Bearer $token'},
        fields: request.fields,
        files: request.files,
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      // 💾 If backend returns a new chat_id, store it for later
      if (response != null &&
          response['data'] != null &&
          response['data']['id'] != null) {
        final newChatId = response['data']['id'].toString();

        // Create or update local chat entry
        messageListModel.update((val) {
          if (val != null) {
            final chats = val.data ?? [];
            final matchIndex = chats.indexWhere((chat) {
              if (isCoach.value) {
                return chat.customerId == userId.value;
              } else {
                return chat.coachId == userId.value;
              }
            });

            if (matchIndex != -1) {
              chats[matchIndex].id = int.tryParse(newChatId);
            } else {
              chats.add(
                Data(
                  id: int.tryParse(newChatId),
                  customerId: isCoach.value ? userId.value : null,
                  coachId: !isCoach.value ? userId.value : null,
                  messages: [],
                ),
              );
            }
            val.data = chats;
          }
        });
      }

      // 🔄 Always refresh chat after send
      await fetchMessageListAPI();
    } catch (e, s) {
      debugPrint('Send Message Error: $e');
      debugPrintStack(stackTrace: s);
    } finally {
      isSending.value = false;
    }
  }


}
