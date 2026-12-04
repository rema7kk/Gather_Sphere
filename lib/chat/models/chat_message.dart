import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class ChatMessage {
  final String? id;
  final String? msg;
  final String? senderId;
  final List<String>? notDeletedIdentities;

  ChatMessage({
    this.id,
    this.msg,
    this.senderId,
    this.notDeletedIdentities,
  });

  factory ChatMessage.fromJson(Map<String, dynamic>? json) {
    return ChatMessage(
      id: json?['id'],
      msg: json?['msg'],
      senderId: json?['senderId'],
      notDeletedIdentities: (json?['not_deleted_identities'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  //toJSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'msg': msg,
      'senderId': senderId,
      'deletedIds': notDeletedIdentities,
    };
  }

  factory ChatMessage.fromFireStore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    return ChatMessage(
      id: data?['id'],
      msg: data?['msg'],
      senderId: data?['senderId'],
      notDeletedIdentities: (data?['not_deleted_identities'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toFireStore() {
    return {
      if (id != null) 'id': id,
      if (msg != null) 'msg': msg,
      if (senderId != null) 'senderId': senderId,
      if (notDeletedIdentities != null)
        'not_deleted_identities': notDeletedIdentities,
    };
  }

  String getChatTime() {
    return DateFormat('h:mm a').format(
      DateTime.fromMillisecondsSinceEpoch(
          (int.parse(id ?? '0') / 1000).round()),
    );
  }
}