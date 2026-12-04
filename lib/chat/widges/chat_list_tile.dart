import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/chat/extensions/date_time_extension.dart';
import 'package:gather_sphere/chat/extensions/int_extension.dart';
import 'package:get/get.dart';

import '../chat_colors.dart';
import '../models/user_chat_model.dart';
import '../screens/view_chat_screen.dart';
import 'chat_cached_image.dart';

class ChatListTile extends StatelessWidget {
  final UserChatModel chatUserRoom;

  const ChatListTile({super.key, required this.chatUserRoom});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => ViewChatScreen(chatUserRoom: chatUserRoom)),
      child: Container(
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: ChatColors.transparent,
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        child: Row(
          children: [
            ClipOval(
              child: AppCachedProfileImage(
                imageUrl: chatUserRoom.profileImage,
                fullName: chatUserRoom.title,
                width: 50,
                height: 50,
                backColor: ChatColors.black.withOpacity(0.07),
              ),
            ),
            // ClipSmoothRect(
            //   radius: const SmoothBorderRadius.all(SmoothRadius(
            //       cornerRadius: 15, cornerSmoothing: cornerSmoothing)),
            //   child: AppCachedProfileImage(
            //     imageUrl: chatUserRoom.profileImage,
            //     fullName: chatUserRoom.title,
            //     width: 50,
            //     height: 50,
            //   ),
            // ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chatUserRoom.title ?? '',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: ChatColors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 2),
                      // const VerifyIcon(isVerified: false)
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    chatUserRoom.lastMsg ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      color: ChatColors.gray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  )
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chatUserRoom.time!.timeAgo(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: ChatColors.gray,
                  ),
                ),
                Opacity(
                  opacity: chatUserRoom.newMsgCount != 0 ? 1 : 0,
                  child: Container(
                    padding: const EdgeInsets.only(
                        top: 10, bottom: 8, left: 8, right: 8),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: ChatColors.primaryColor),
                    child: Text(
                      (chatUserRoom.newMsgCount == -1
                          ? ''
                          : chatUserRoom.newMsgCount?.makeToString() ?? ''),
                      style: const TextStyle(
                        fontSize: 14,
                        color: ChatColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
