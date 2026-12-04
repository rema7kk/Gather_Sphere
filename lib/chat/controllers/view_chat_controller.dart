import 'dart:async';
import 'dart:developer';


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/chat/chat_constants.dart';
import 'package:gather_sphere/chat/extensions/string_extension.dart';
import 'package:gather_sphere/common/models/user_model.dart';
import 'package:gather_sphere/helpers/app_helper.dart';
import 'package:get/get.dart';

import '../../helpers/pref_helper.dart';
import '../models/chat_message.dart';
import '../models/user_chat_model.dart';

class ViewChatController extends GetxController {
  bool isLoading = false;
  ScrollController scrollController = ScrollController();
  DocumentReference? documentSender;
  DocumentReference? documentReceiver;
  CollectionReference? chatMessagesCol;
  StreamSubscription? messagesListener;
  StreamSubscription? userListener;
  // StreamSubscription? myUserListener;
  List<ChatMessage> messages = [];

  UserChatModel? userChat;
  // ChatUserRoom? myChatRoom;
  QueryDocumentSnapshot<ChatMessage>? lastMsgQuery;

  /// the date of last message deleted
  String deleteId = '';
  bool isFirstTime = true;
  // ActivityModel? room;
  UserModel? user;
  FirebaseFirestore db = FirebaseFirestore.instance;
  TextEditingController messageTextController = TextEditingController();
  String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  UserModel? myUser = PrefHelper.getUserData();
  // RequestModel? requestModel;

  ViewChatController({this.user, UserChatModel? userChatModel}) {
    // log("::::::::: USer Data: $user");
    if (userChatModel != null) {
      userChat = userChatModel;
    } else if (user != null) {
      // -- when open the chat with the user from the user profile screen
      userChat = UserChatModel(
        conversationId: user?.uid?.toConversationId(),
        title: user?.name ?? 'User',
        profileImage: user?.photoUrl ?? '',
        userIdOrRoomId: user?.uid,
      );
      print('::::::In Chat User: ${userChat?.conversationId}');
    }
    var firebaseUserIdentity = userChat?.userIdOrRoomId?.toString();

    // مستند بيانات المستخدم المخزن لدي
    documentSender = db
        .collection(ChatConstants.usersCollection)
        .doc(currentUserId)
        .collection(ChatConstants.usersListCollection)
        .doc(firebaseUserIdentity);

    // مستند بياناتي المخزن لدى المستخدم
    documentReceiver = db
        .collection(ChatConstants.usersCollection)
        .doc(firebaseUserIdentity)
        .collection(ChatConstants.usersListCollection)
        .doc(currentUserId);
    //
    chatMessagesCol = db
        .collection(ChatConstants.chatsCollection)
        .doc(userChat?.conversationId)
        .collection(ChatConstants.messagesCollection);

    // PrefHelper.setStoredConversation(userChat?.conversationId ?? '');
  }

  @override
  void onReady() {
    fetchDetailWithAPI();
    super.onReady();
  }

  @override
  void onInit() {
    scrollController.addListener(
      () {
        if (scrollController.offset ==
            scrollController.position.maxScrollExtent) {
          if (!isLoading) {
            loadOldData();
          }
        }
      },
    );
    super.onInit();
  }

  @override
  void onClose() {
    messagesListener?.cancel();
    userListener?.cancel();

    // PrefHelper.setStoredConversation('');

    // UserPresenceService.disposeListenToSpeificUserStatus();
    super.onClose();
  }

  Future<void> getCurrentUserData() async {
    if (PrefHelper.getUserData() != null) {
      myUser = PrefHelper.getUserData();
    } else {
      final doc = await db.collection(ChatConstants.usersCollectionName)
        .doc(FirebaseAuth.instance.currentUser?.uid).get();

      if (doc.exists && doc.data() != null) {
        myUser = UserModel.fromMap(doc.data() ?? {}, doc.id);
      }
    }
  }
  
  Future<UserModel?> getUserData(String? uid) async {
    final doc = await db.collection(ChatConstants.usersCollectionName)
      .doc(uid).get();

    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data() ?? {}, doc.id);
    }
    return null;
  }

  // void sendMsg() {
  //   if (messageTextController.text.isEmpty) {
  //     return;
  //   }
  //   commonSend(type: MessageType.text);
  // }

  void commonSend() async {
    log('========== Send message');
    // OAuthTokenService.instance.getToken();
    // return;

    if (messageTextController.text.isEmpty) {
      return;
    }

    try {
      var date = DateTime.now();
      var lastMsg = messageTextController.text;

      userChat?.lastMsg = lastMsg;
      userChat?.time = date;
      userChat?.newMsgCount = 0;
      userChat?.isDeleted = false;

      // -- if it the first time to send, then create new chat record (with user info)
      // in my user list collection
      if (deleteId == '' && messages.isEmpty) {
        userChat?.creatorUserId = myUser?.uid;
        userChat?.status = 1;
        documentSender?.set(userChat?.toFireStore(), SetOptions(merge: true)).catchError((e){});

        var myChatData = UserChatModel(
          // isMute: false,
          profileImage: myUser?.photoUrl,
          conversationId: userChat?.conversationId,
          lastMsg: lastMsg,
          title: myUser?.name,
          time: date,
          userIdOrRoomId: myUser?.uid,
          newMsgCount: 1,
          isDeleted: false,
        );

        documentReceiver?.set(myChatData.toFireStore(), SetOptions(merge: true)).catchError((e){});
      }
      
      // log('Update data: ${userChat?.toJson()}');
      documentSender?.update({
        ChatConstants.lastMsg: lastMsg,
        ChatConstants.time: date,
      }).catchError((e){});

      documentReceiver?.update({
        ChatConstants.lastMsg: lastMsg,
        ChatConstants.newMsgCount: FieldValue.increment(1),
        ChatConstants.time: date,
      }).catchError((e){});
 

      // -- create message record and store it in chat collection
      var map = ChatMessage(
        id: date.microsecondsSinceEpoch.toString(),
        msg: messageTextController.text,
        senderId: myUser?.uid,
      ).toJson();

      chatMessagesCol?.doc(date.millisecondsSinceEpoch.toString()).set(map).catchError((e){});
      log(':::::: Send form conversation: ${userChat?.conversationId ?? ''}');

      messageTextController.text = '';

      // -- send notification
      // FireNotificationService.instance.sendChatNotificationToToken(
      //   title: '${myUser?.firstName?? ''} ${myUser?.lastName ?? ''}',
      //   body: lastMsg,
      //   conversationId: userChat?.conversationId ?? '',
      //   token: user?.deviceToken ?? '',
      //   senderId: myUser?.id ?? '',
      // );      
    } on FirebaseException catch (e) {
      AppHelper.showToastSnackBar(message: e.toString(), isError: true);
    } catch (e) {
      AppHelper.showToastSnackBar(message: e.toString(), isError: true);
    }
  }

  void fetchDetailWithAPI() async {
    // log(':::::: Current User data on cache:  ${myUser?.toJson() ?? ''}');
    try {
      user = await getUserData(userChat?.userIdOrRoomId);
      userListener = db
          .collection(ChatConstants.usersCollection)
          .doc(myUser?.uid)
          .collection(ChatConstants.usersListCollection)
          .doc('${userChat?.userIdOrRoomId ?? 0}')
          .snapshots()
          .listen((event) {
        final data = event.data();
        if (data != null && data['type'] != 2) {
          // log("::::::: DAta: ${event.data()}");
          userChat = UserChatModel.fromJson(data);
        }
        // log(":::::::: User Chat: ${chatUserRoom?.toJson()}");
        deleteId = userChat?.deletedId ?? '';
        if (isFirstTime) {
          fetchMessages();
        }
        update();
      });
    } on FirebaseException catch (e) {
      AppHelper.showToastSnackBar(message: e.toString(), isError: true);
    } catch (e) {
      AppHelper.showToastSnackBar(message: e.toString(), isError: true);
    }
  }

  Future<void> markAsRead() async {
    print(':::::::::::::::::::::Mark as read');
    try {
      log('::::::::: Mark as Read');
      await documentSender?.update({ChatConstants.newMsgCount: 0});
    } on FirebaseException catch (e) {
      log('Firebase Exception: $e');
    } catch (e) {
      log('Unknown Exception: $e');
    }
  }

  void fetchMessages() {
    try {
      if (messagesListener != null) return;

      messagesListener = chatMessagesCol
          ?.withConverter(
            fromFirestore: ChatMessage.fromFireStore,
            toFirestore: (value, options) => value.toFireStore(),
          )
          // -- only get the messegas where them date greater than the date of last clear chat
          .where(ChatConstants.id, isGreaterThan: deleteId)
          .orderBy(ChatConstants.id, descending: true)
          .limit(ChatConstants.pagination)
          .snapshots()
          .listen((event) {
        if (messages.isNotEmpty) markAsRead();

        isFirstTime = false;
        for (var element in event.docChanges) {
          var data = element.doc.data();
          if (data != null) {
            switch (element.type) {
              case DocumentChangeType.added:
                // print("add");
                messages.add(data);
                messages.sort(
                  (a, b) => (b.id ?? '').compareTo((a.id ?? '')),
                );
                update();
                break;
              case DocumentChangeType.modified:
                // print("modify");
                // var index = messages.indexWhere((element) => element.id == data.id);
                break;
              case DocumentChangeType.removed:
                // print("remove");
                messages.remove(data);
                update();
                break;
            }
          }
        }
        if (lastMsgQuery != null) {
          lastMsgQuery = event.docs.last;
        }
      });
    } on FirebaseException catch (e) {
      log('Firebase Exception: $e');
    } catch (e) {
      log('Unknown Exception: $e');
    }
  }

  void loadOldData() {
    if (lastMsgQuery == null) {
      return;
    }
    isLoading = true;
    chatMessagesCol
        ?.withConverter(
          fromFirestore: ChatMessage.fromFireStore,
          toFirestore: (value, options) => value.toFireStore(),
        )
        .where(ChatConstants.id, isGreaterThan: deleteId)
        .orderBy(ChatConstants.id, descending: true)
        .startAfterDocument(lastMsgQuery!)
        .limit(ChatConstants.pagination)
        .get()
        .then((value) {
      isLoading = false;
      for (var element in value.docs) {
        messages.add(element.data());
      }
      if (value.docs.isNotEmpty) {
        lastMsgQuery = value.docs.last;
      }
      update();
    });
  }
}
