import 'package:firebase_auth/firebase_auth.dart';

extension StringOption on String {
  String toConversationId() {
    var array = [FirebaseAuth.instance.currentUser?.uid, this]..sort();
    return array.join('-');
  }
}