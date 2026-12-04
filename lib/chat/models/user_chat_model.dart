
import 'package:cloud_firestore/cloud_firestore.dart';

class UserChatModel {
  /// يعني هل أنا حضرت المستخدم ام لا
  String? conversationId;
  String? deletedId;
  bool? isDeleted;
  String? lastMsg;
  int? newMsgCount;
  String? title;
  String? profileImage;
  String? userIdOrRoomId;
  DateTime? time;
  DateTime? expireDate;

  String? creatorUserId;
  int? status;
  List<Map<String, dynamic>>? services;
  String? type;
  String? requestId;

  UserChatModel({
    this.requestId,
    this.conversationId,
    this.deletedId,
    this.isDeleted,
    this.lastMsg,
    this.newMsgCount,
    this.time,
    this.expireDate,
    this.title,
    this.profileImage,
    this.userIdOrRoomId,
    this.creatorUserId,
    this.status,
    this.services,
    this.type,
  });

  factory UserChatModel.fromFireStore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    return UserChatModel(
      requestId: data?['requestId'] ?? '',
      conversationId: data?['conversationId'],
      deletedId: data?['deletedId'],
      isDeleted: data?['isDeleted'],
      lastMsg: data?['lastMsg'],
      newMsgCount: data?['newMsgCount'],
      time: (data?['time'] as Timestamp?)?.toDate(),
      expireDate: (data?['expireDate'] as Timestamp?)?.toDate(),
      title: data?['title'],
      profileImage: data?['profileImage'],
      userIdOrRoomId: data?['userIdOrRoomId'],
      creatorUserId: data?['creatorUserId'],
      status: data?['status'],
      services: data?['services']?.cast<Map<String, dynamic>>(),
      type: data?['type'],
    );
  }

  Map<String, dynamic> toFireStore() {
    return {
      if (conversationId != null) 'conversationId': conversationId,
      if (deletedId != null) 'deletedId': deletedId,
      if (isDeleted != null) 'isDeleted': isDeleted,
      if (lastMsg != null) 'lastMsg': lastMsg,
      if (newMsgCount != null) 'newMsgCount': newMsgCount,
      if (time != null) 'time': time,
      'expireDate': expireDate ?? DateTime.now().add(const Duration(days: 2)),
      if (title != null) 'title': title,
      if (profileImage != null) 'profileImage': profileImage,
      if (userIdOrRoomId != null) 'userIdOrRoomId': userIdOrRoomId,
      if (creatorUserId != null) 'creatorUserId': creatorUserId,
      if (status != null) 'status': status,
      if (services != null) 'services': services,
      if (type != null) 'type': type,
      'requestId': requestId,
    };
  }

  factory UserChatModel.fromJson(Map<String, dynamic> json) {
    return UserChatModel(
      requestId: json['requestId'] ?? '',
      conversationId: json['conversationId'],
      deletedId: json['deletedId'],
      isDeleted: json['isDeleted'],
      lastMsg: json['lastMsg'],
      newMsgCount: json['newMsgCount'],
      time: (json['time'] as Timestamp?)?.toDate(),
      expireDate: (json['expireDate'] as Timestamp?)?.toDate(),
      title: json['title'],
      profileImage: json['profileImage'],
      userIdOrRoomId: json['userIdOrRoomId'],
      creatorUserId: json['creatorUserId'],
      status: json['status'],
      services: json['services']?.cast<Map<String, dynamic>>(),
      type: json['type'],
    );
  }

  Map<String, Object?> toJson() {
    return {
      'conversationId': conversationId,
      'deletedId': deletedId,
      'isDeleted': isDeleted,
      'lastMsg': lastMsg,
      'newMsgCount': newMsgCount,
      'time': time,
      'expireDate': expireDate,
      'title': title,
      'profileImage': profileImage,
      'userIdOrRoomId': userIdOrRoomId,
      'creatorUserId': creatorUserId,
      'status': status,
      'services': services,
      'type': type,
    };
  }
}