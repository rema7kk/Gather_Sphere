import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../chat_colors.dart';
import '../controllers/view_chat_controller.dart';
import '../models/chat_message.dart';

class ChatBubble extends StatelessWidget {
  final ViewChatController controller;
  final int index;
  final ChatMessage message;
  final bool isFromRoom;
  final String? senderName;

  const ChatBubble({
    super.key,
    required this.index,
    required this.message,
    required this.controller,
    this.isFromRoom = false,
    this.senderName,
  });

  @override
  Widget build(BuildContext context) {
    var isMyMsg = message.senderId == FirebaseAuth.instance.currentUser?.uid;

    return Row(
      mainAxisAlignment:
          isMyMsg ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        isMyMsg ? const Spacer() : Container(),
        Column(
          crossAxisAlignment:
              isMyMsg ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(maxWidth: Get.width * 0.6),
              padding: EdgeInsets.only(
                top: 10,
                bottom: message.msg == '' ? 5 : 10,
                right: 10,
                left: 10,
              ),
              margin: const EdgeInsets.symmetric(vertical: 3),
              decoration: ShapeDecoration(
                color: isMyMsg
                    ? ChatColors.primaryColor
                    : ChatColors.userBubbleColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.msg ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isMyMsg
                          ? ChatColors.white
                          : ChatColors.white.withOpacity(0.9),
                    ),
                  )
                ],
              ),
            ),
            Text(
              message.getChatTime(),
              style: TextStyle(
                fontSize: 12,
                color: isMyMsg
                    ? ChatColors.black
                    : ChatColors.black.withOpacity(0.8),
              ),
            ),
            const SizedBox(
              height: 4,
            )
          ],
        ),
        !isMyMsg ? const Spacer() : Container(),
      ],
    );
  }
}

class ChatButton extends StatelessWidget {
  final String title;
  final Color color;
  final Function()? onTap;

  const ChatButton(
      {super.key, required this.title, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 30),
        decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(100)),
        child: Text(
          title.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: ChatColors.white,
          ).copyWith(color: color),
        ),
      ),
    );
  }
}
