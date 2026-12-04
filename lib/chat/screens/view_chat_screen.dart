import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../common/models/user_model.dart';
import '../chat_colors.dart';
import '../models/user_chat_model.dart';
import '../widges/chat_bubble.dart';
import '../controllers/view_chat_controller.dart';
import '../widges/chat_top_bar.dart';

class ViewChatScreen extends StatelessWidget {
  final UserModel? user;
  final UserChatModel? chatUserRoom;

  final ViewChatController controller;

  ViewChatScreen({super.key, this.user, this.chatUserRoom})
      : controller = Get.put(ViewChatController(
          user: user,
          userChatModel: chatUserRoom,
        ));

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        // PrefHelper.setStoredConversation('');
        controller.markAsRead();

        if (didPop) return;
        Get.back(closeOverlays: true);
      },
      child: Scaffold(
        // backgroundColor: ChatColors.white,
        appBar: ChatTopBar(
          title: controller.userChat?.title ?? '',
          // services: controller.userChat?.services ?? [],
          image: controller.userChat?.profileImage,
          onTap: () {
            // Go to user profile
          },
        ),
        body: GetBuilder<ViewChatController>(
          init: controller,
          builder: (controller) {
            return Column(
              children: [   
                Expanded(
                  child: ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    reverse: true,
                    itemCount: controller.messages.length,
                    padding: const EdgeInsets.all(10),
                    controller: controller.scrollController,
                    itemBuilder: (context, index) {
                      var message = controller.messages[index];
                      return ChatBubble(
                        controller: controller,
                        index: index,
                        message: message,
                      );
                    },
                  ),
                ),

                GetBuilder<ViewChatController>(
                  init: controller,
                  builder: (context) {
                    // return Column(children: bottomWidget);
                    return sendMessageBottom(controller);
                  }
                ),
                // sendMessageBottom(controller),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> get bottomWidget {
    List<Widget> widgets = [];
    if (controller.userChat != null) {
      final expireDate = controller.userChat!.expireDate ?? DateTime.now();
      log('::::::: Request Expire date: $expireDate');
      final currentDate = DateTime.now();

      DateTime finalExpireDate = expireDate.add(const Duration(days: 2));

      // if (controller.requestModel != null && controller.requestModel!.paymentStatus != 'paid') {
      //   finalExpireDate = expireDate;  
      //   log('------- Request Payment: ${controller.requestModel?.paymentStatus} -- Expire date: ${controller.requestModel?.expireDate}');
      // }

      final difference = expireDate.difference(finalExpireDate) ?? 0;
      log('::::::::difference: $expireDate - $finalExpireDate - $difference');

      // if (difference < 0) {
      if (currentDate.isAfter(finalExpireDate)) {
        widgets.add(expireChatWidget()); // Display end message if expired
      } else if (currentDate.isAfter(expireDate) && currentDate.isBefore(finalExpireDate)) {
        widgets.addAll([warningExpireChatWidget(finalExpireDate), sendMessageBottom(controller)]); // Warning if less than 48 hours
      }
      // else if (controller.requestModel != null && controller.requestModel!.paymentStatus != 'paid' && currentDate.isAfter(finalExpireDate.subtract(Duration(days: 2)))) {
      //   widgets.addAll([warningExpirePaymentChatWidget(finalExpireDate), sendMessageBottom(controller)]); // Warning if less than 48 hours
      // } else {
      //   widgets.add(sendMessageBottom(controller)); // Normal chat box
      // }
    }
    return widgets;
  }


  Widget sendMessageBottom(ViewChatController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: 5),
            Expanded(
              child: Container(
                decoration: ShapeDecoration(
                  color: const Color(0xffd5d5d9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                ),
                padding: const EdgeInsets.only(
                    left: 15, top: 2, right: 2, bottom: 4),
                height: 44,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        child: TextField(
                          controller: controller.messageTextController,
                          maxLines: 5,
                          minLines: 1,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: 'Write here',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: ChatColors.gray,
                            ),
                            border: InputBorder.none,
                            counterText: '',
                            isDense: true,
                            contentPadding: EdgeInsets.all(0),
                          ),
                          cursorColor: ChatColors.primaryColorLight,
                          style: const TextStyle(
                              fontSize: 14, color: ChatColors.black),
                          textInputAction: TextInputAction.newline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: controller.commonSend,
              child: const SendBtn(),
            ),
            const SizedBox(width: 5),
          ],
        ),
      ),
    );
  }

  Widget warningExpireChatWidget(DateTime expireDate) {
    final expireTime = DateFormat('yyyy/MM/dd hh:mm a').format(expireDate);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
      decoration: ShapeDecoration(
        color: Colors.red[600],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: Text(
        "The conversation with this user will be closed soon at $expireTime due to the end of the service time with the user.",
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: ChatColors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
  
  Widget warningExpirePaymentChatWidget(DateTime expireDate) {
    final expireTime = DateFormat('yyyy/MM/dd hh:mm a').format(expireDate);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
      decoration: ShapeDecoration(
        color: Colors.red[600],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: Text(
        "The conversation with this user will be closed soon at $expireTime due to non-payment of services fees.",
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: ChatColors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget expireChatWidget() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
      decoration: ShapeDecoration(
        color: ChatColors.gray,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: const Text(
        "The conversation time with this user has expired due to the user's service time expiring.",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: ChatColors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}


class SendBtn extends StatelessWidget {
  const SendBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: ChatColors.primaryColor,
      foregroundColor: ChatColors.iconColor,
      radius: 22,
      child: Container(
        padding: const EdgeInsets.only(left: 0),
        child: const Icon(Icons.send, size: 22),
      ),
    );
  }
}
