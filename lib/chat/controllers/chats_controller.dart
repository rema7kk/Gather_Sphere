import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gather_sphere/chat/extensions/string_extension.dart';
import 'package:get/get.dart';

import '../../helpers/app_helper.dart';
import '../../helpers/pref_helper.dart';
import '../chat_constants.dart';
import '../models/user_chat_model.dart';
import '../widges/confirmation_sheet.dart';


class ChatsController extends GetxController {
  List<UserChatModel> chats = [];
  RxList chatsUnreadMsgCount = [].obs;
  StreamSubscription? chatsListener;
  RxBool isFetching = false.obs;

  var db = FirebaseFirestore.instance;
  User? myUser = FirebaseAuth.instance.currentUser;

  @override
  void onReady() {
    fetchChats();

    super.onReady();
  }

  Future<void> createChatWithUser({
    required String userId,
    required String userFullName,
    String? userImage,
    required List<Map<String, dynamic>> services,
    required String type,
    required DateTime expireDate,
    required String requestId,
  }) async {
    final myUser = PrefHelper.getUserData();
    log(':::::: Create Chat With User id: $userId and request id: $requestId');

    if (myUser == null) {
      await AppHelper.showReLoginDialog();
      await FirebaseAuth.instance.signOut();
      // PrefHelper.instance.setUserType(null);
      // PrefHelper.instance.setBaseUserData(null);
      return;
    }

    // -- fill my chat data
    final myChatData = UserChatModel(
      requestId: requestId,
      conversationId: userId.toConversationId(),
      title: myUser.name,
      profileImage: myUser.photoUrl,
      userIdOrRoomId: myUser.uid,
      creatorUserId: myUser.uid,
      isDeleted: false,
      status: 1,
      time: DateTime.now(),
      services: services,
      type: 'Tour Guide',
      expireDate: expireDate,
    );

    // -- Store my chat data to users chats list
    db.collection(ChatConstants.usersCollectionName).doc(userId)
      .collection(ChatConstants.usersListCollection).doc(myChatData.userIdOrRoomId)
      .set(myChatData.toFireStore(), SetOptions(merge: true));
    
    // -- fill user chat data 
    final userChatData = UserChatModel(
      requestId: requestId,
      conversationId: userId.toConversationId(),
      title: userFullName,
      profileImage: userImage,
      userIdOrRoomId: userId,
      creatorUserId: myUser.uid,
      isDeleted: false,
      status: 1,
      time: DateTime.now(),
      services: services,
      type: type,
      expireDate: expireDate,
    );

    // -- Store the user chat data to my chats list
    db.collection(ChatConstants.usersCollectionName).doc(myUser.uid)
      .collection(ChatConstants.usersListCollection).doc(userChatData.userIdOrRoomId)
      .set(userChatData.toFireStore(), SetOptions(merge: true));
  }

  void fetchChats() {
    isFetching.value = true;
    print(':::::::::::::::::::::::: Fetch Chat');
    chatsListener = db
        .collection(ChatConstants.usersCollectionName)
        .doc(myUser?.uid ?? '')
        .collection(ChatConstants.usersListCollection)
        .where(ChatConstants.isDeleted, isEqualTo: false)
        .snapshots()
        .listen((event) {
      chats.clear();
      for (var element in event.docs) {
        final chat = UserChatModel.fromJson(element.data());
        chats.add(chat);
        chatsUnreadMsgCount.add(chat.newMsgCount.obs);
      }
      chats.sort(
        (a, b) => ((b.time ?? DateTime.now()).compareTo(a.time ?? DateTime.now())),
      );
      update();
    });
    isFetching.value = false;
  }

  // -- clear the messages in the chat
  void clearChat(UserChatModel chatUserRoom) {
    Get.bottomSheet(
      ConfirmationSheet(
        desc: 'After clearing the chat, you can not restore your messages. Messages will be cleared from your account.',
        buttonTitle: 'Clear Chat',
        onTap: () {
          var date = DateTime.now().microsecondsSinceEpoch.toString();
          
          db
              .collection(ChatConstants.usersCollection)
              .doc(myUser?.uid)
              .collection(ChatConstants.usersListCollection)
              .doc('${chatUserRoom.userIdOrRoomId}')
              .update({ChatConstants.deletedId: date});
        },
      ),
    );
  }

  void markToggle(UserChatModel chatUserRoom) {
    db
        .collection(ChatConstants.usersCollection)
        .doc(myUser?.uid)
        .collection(ChatConstants.usersListCollection)
        .doc('${chatUserRoom.userIdOrRoomId}')
        .update({
      ChatConstants.newMsgCount: (chatUserRoom.newMsgCount == 0) ? -1 : 0
    });
  }

  @override
  void onClose() {
    chatsListener?.cancel();
    super.onClose();
  }
}
