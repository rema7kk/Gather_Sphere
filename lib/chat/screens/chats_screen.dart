import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../chat_colors.dart';
import '../models/user_chat_model.dart';
import '../widges/chat_list_tile.dart';
import '../controllers/chats_controller.dart';
import '../widges/x_mark_button.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatsController>(
      init: Get.put(ChatsController()),
      builder: (controller) => Scaffold(
          appBar: AppBar(title: const Text('Chats')),
          body: ListView.builder(
            padding: const EdgeInsets.only(top: 0),
            itemCount: controller.chats.length,
            itemBuilder: (context, index) {
              var chatUserRoom = controller.chats[index];
              return GestureDetector(
                onLongPress: () => _showChatOptions(controller, chatUserRoom),
                child: ChatListTile(chatUserRoom: chatUserRoom),
              );
            },
          ),
        ),
    );
  }

  void _showChatOptions(ChatsController controller, UserChatModel chatUserRoom) {
    Get.bottomSheet(
      Wrap(
        children: [
          Container(
            decoration: const ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              color: ChatColors.white,
            ),
            padding: const EdgeInsets.all(25),
            child: SafeArea(
              top: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChatSheetHeader(controller, chatUserRoom),
                  const SizedBox(height: 40),
                  ChatSheetButton(
                    title: chatUserRoom.newMsgCount == 0
                        ? 'Mark as unread'
                        : 'Mark as read',
                    onTap: () => controller.markToggle(chatUserRoom),
                    showDivider: false,
                  ),
                  const Divider(color: ChatColors.iconColor),
                  const SizedBox(height: 5),

                  ChatSheetButton(
                    title: 'Clear Chat',
                    showDivider: false,
                    onTap: () => controller.clearChat(chatUserRoom),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatSheetHeader(
      ChatsController controller, UserChatModel chatUserRoom) {
    return Row(
      children: [
        Text(
          chatUserRoom.title ?? '',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        const Spacer(),
        const XMarkButton(color: ChatColors.black),
      ],
    );
  }
}

class ChatSheetButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final bool showDivider;

  const ChatSheetButton({
    super.key,
    required this.title,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.back();
        onTap();
      },
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: const EdgeInsets.only(top: 5, bottom: 8),
        decoration: BoxDecoration(
          // color: ChatColors.lightGray,
          border: showDivider
              ? const Border(bottom: BorderSide(color: ChatColors.iconColor))
              : null,
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: ChatColors.black,
          ),
        ),
      ),
    );
  }
}
