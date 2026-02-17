import 'dart:io';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_image_picker.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/features/messaging/controller/message_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class MessageScreen extends GetView<MessageController> {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController messageController = TextEditingController();
    final ImagePicker picker = ImagePicker();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        title: Obx(() {
          // 🔍 Find the correct chat by user_id (customer or coach)
          final chats = controller.messageListModel.value.data ?? [];
          final chat = chats.firstWhereOrNull((element) {
            if (controller.isCoach.value) {
              return element.customerId == controller.userId.value;
            } else {
              return element.coachId == controller.userId.value;
            }
          });

          final isCoach = controller.isCoach.value;

          return Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(
                  isCoach
                      ? (chat?.customer?.profilePhotoUrl ??
                      'https://via.placeholder.com/150')
                      : (chat?.coach?.profilePhotoUrl ??
                      'https://via.placeholder.com/150'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: appText(
                  isCoach
                      ? (chat?.customer?.displayName ??chat?.customer?.name?? 'Client')
                      : (chat?.coach?.displayName ?? chat?.coach?.name ?? 'Coach'),
                             maxLines:5,fontSize: 14,color: AppColors.white
                ),
              ),
            ],
          );
        }),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final chats = controller.messageListModel.value.data;
        final chat = chats?.firstWhereOrNull((element) {
          if (controller.isCoach.value) {
            return element.customerId == controller.userId.value;
          } else {
            return element.coachId == controller.userId.value;
          }
        });

// If chat or messages are empty, still show empty view but with input active
        final messages = chat?.messages ?? [];

        return Column(
          children: [
            // 🗨️ Messages List
            Expanded(
              child: messages.isEmpty
                  ? const Center(child: Text("No messages yet — start chatting!"))
                  : LayoutBuilder(
                builder: (context, constraints) {
                  final scrollController = ScrollController();

                  // Auto-scroll to bottom when widget builds
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (scrollController.hasClients) {
                      scrollController.jumpTo(scrollController.position.maxScrollExtent);
                    }
                  });

                  return ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    reverse: true, // 👈 this makes the list start from bottom
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index]; // 👈 remove manual reverse logic
                      final bool isMine = controller.isCoach.value
                          ? msg.senderId == chat?.coachId.toString()
                          : msg.senderId == chat?.customerId.toString();

                      return Align(
                        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isMine
                                ? AppColors.appColor.withOpacity(0.9)
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (msg.attachment != null && msg.attachment!.isNotEmpty)
                                InkWell(
                                  onTap: (){
                                    Get.to(FullScreenImagePage(imageProvider: NetworkImage(msg.attachment.toString())));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 5),
                                    child: Image.network(
                                      msg.attachment!,
                                      width: 180,
                                      height: 180,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              if ((msg.message ?? '').isNotEmpty)
                                Text(
                                  msg.message ?? '',
                                  style: TextStyle(
                                    color: isMine ? Colors.white : Colors.grey.shade900,
                                  ),
                                ),
                              const SizedBox(height: 3),
                              Text(
                                msg.createdAt != null ? msg.createdAt!.substring(11, 16) : '',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isMine ? Colors.white70 : Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );

                },
              ),
            ),

            // 📝 Input area (always active)
            SafeArea(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.attach_file),
                      onPressed: () async {
                        final picked = await picker.pickImage(source: ImageSource.gallery);
                        if (picked != null) {
                          _showAttachmentDialog(
                            context,
                            File(picked.path),
                            messageController,
                          );
                        }
                      },
                    ),
                    Expanded(
                      child: TextField(
                        controller: messageController,
                        decoration: const InputDecoration(
                          hintText: 'Type a message...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Obx(() {
                      return IconButton(
                        icon: controller.isSending.value
                            ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                            : const Icon(Icons.send, color: AppColors.appColor),
                        onPressed: () async {
                          final text = messageController.text.trim();
                          if (text.isEmpty) return;
                          await controller.sendMessageAPI(message: text);
                          messageController.clear();
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  /// 📎 Image + caption dialog
  void _showAttachmentDialog(
      BuildContext context, File file, TextEditingController messageCtrl) {
    Get.defaultDialog(
      backgroundColor: AppColors.white,
      title: "Send Attachment",
      content: Column(
        children: [
          Image.file(file, width: 200, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(flex: 3,
                child: TextField(
                  controller: messageCtrl,
                  decoration: const InputDecoration(
                    hintText: "Type a caption...",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 10,),
              Expanded(
                child: appButton("",
                  btnColor: AppColors.white,
                  btnBoarder: Border.all(color: AppColors.buttonColor),
                  txtColor: AppColors.appColor,
                  padding: EdgeInsets.all(15),
                  suffixWidget: Icon(Icons.send,color: AppColors.iconColor,),
                  setSize: false,
                  onTap: () async {
                    final msg = messageCtrl.text.trim();
                    await controller.sendMessageAPI(
                      message: msg,
                      attachment: file,
                    );
                    messageCtrl.clear();
                    Get.back();
                  },
                ),
              )
            ],
          ),

        ],
      ),
    );
  }
}
