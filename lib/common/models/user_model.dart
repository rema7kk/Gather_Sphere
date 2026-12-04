import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';

import '../../helpers/app_helper.dart';
import '../enums/user_type_enum.dart';



class UserModel {
  String? uid;
  String name;
  String email;
  String username;
  UserTypeEnum type;
  String? password;
  String? photoUrl;
  String? gender;
  String deviceToken;
  DateTime createAt;
  List<String> participatingEventsIds;
  bool isActive;


  UserModel({
    this.uid,
    required this.name,
    required this.email,
    required this.username,
    required this.type,
    this.password,
    this.photoUrl,
    this.gender,
    required this.deviceToken,
    required this.createAt,
    this.participatingEventsIds = const [],
    this.isActive = true,
  });

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? username,
    UserTypeEnum? type,
    int? age,
    String? password,
    String? studentID,
    String? idPassword,
    String? photoUrl,
    String? gender,
    String? deviceToken,
    DateTime? createAt,
    List<String>? participatingEventsIds,
    bool? isActive
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      type: type ?? this.type,
      password: password ?? this.password,
      photoUrl: photoUrl ?? this.photoUrl,
      gender: gender ?? this.gender,
      deviceToken: deviceToken ?? this.deviceToken,
      createAt: createAt ?? this.createAt,
      participatingEventsIds: participatingEventsIds ?? this.participatingEventsIds,
      isActive: isActive ?? this.isActive
    );
  }

  UserModel copyWithMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? uid,
      name: map['name'] ?? name,
      email: map['email'] ?? email,
      username: map['username'] ?? username,
      type: map['type'] != null? UserTypeEnum.values.byName(map['type']) : type,
      password: map['password'] ?? password,
      photoUrl: map['photoUrl'] ?? photoUrl,
      gender: map['gender'] ?? gender,
      deviceToken: map['deviceToken'] ?? deviceToken,
      createAt: map['createAt'] ?? createAt,
      participatingEventsIds: map['participatingEventsIds'] ?? participatingEventsIds,
      isActive: map['isActive'] ?? isActive
    );
  }

  Map<String, dynamic> authInfoMap() {
    return {
      'email': email,
      'password': password,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'username': username,
      'type': type.name,
      'photoUrl': photoUrl,
      'gender': gender,
      'deviceToken': deviceToken,
      'createAt': createAt.toString(), // createAt(),
      'participatingEventsIds': participatingEventsIds,
      'isActive': isActive,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    if (map['createAt'] != null) {
      if (map['createAt'] is Timestamp) {
        map['createAt'] = map['createAt'].toDate();
      } else if (map['createAt'] is String) {
        map['createAt'] = DateTime.parse(map['createAt']);
      }
    }
    return UserModel(
      uid: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      username: map['username'] ?? '',
      type: UserTypeEnum.values.byName(map['type'] ?? 'learner'),
      password: map['password'],
      photoUrl: map['photoUrl'],
      gender: map['gender'],
      deviceToken: map['deviceToken'] ?? '',
      createAt: map['createAt'],
      participatingEventsIds: List<String>.from(map['participatingEventsIds'] ?? []),
      isActive: map['isActive'] ?? true
    );
  }

  @override
  String toString() {
    return 'StudentModel(uid: $uid, name: $name, email: $email, username: $username type: $type password: $password, gender: $gender, deviceToken: $deviceToken, createAt: $createAt, participatingEventsIds: $participatingEventsIds, isActive: $isActive)';
  }

// ===================================================================== //
  // ================= Start Object Functions =======================
  Future<bool> updateUserToken() async {
    // try {
    //   final deviceToken = await FireNotificationService.getToken();
    //   if (deviceToken != null) {
    //     await FirebaseFirestore.instance.collection('users').doc(uid)
    //       .update({'deviceToken': deviceToken});
    //     log('::::::: Successful update deeviceToken to: $deviceToken');

    //     return true;
    //   }
    // } on FirebaseException catch (e) {
    //   log(' ????? Error: ${e.message}');
    // } catch (e) {
    //   log(' ????? Error: $e');
    // }
    return false;
  }
  // ================= End Object Functions =======================
// ===================================================================== //


// ===================================================================== //
  // ================= Start Model Functions =======================

  static Future<List<UserModel>> getAllUsers() async {
    List<UserModel> usersList = [];
    final usersDoc = await FirebaseFirestore.instance.collection('users').get();

    // extract the courses data from firbase docs
    log("::::: Success get user data");
    for (var doc in usersDoc.docs) {
      final user = UserModel.fromMap(doc.data(), doc.id);
      user.uid = doc.id;
      usersList.add(user);
    }
    return usersList;
  }
  
  static void listenToAllUsers({
    void Function(List<UserModel> users)? onData,
  }) async {
    FirebaseFirestore.instance.collection('users')
      .snapshots().listen((event) {
        List<UserModel> usersList = [];
        // extract the courses data from firbase docs
        log("::::: Success get user data");
        for (var doc in event.docs) {
          final user = UserModel.fromMap(doc.data(), doc.id);
          user.uid = doc.id;
          usersList.add(user);
        }

        onData?.call(usersList);
      });    
  }
  

  static Future<UserModel?> getUserInfoById(String? uid) async {
    try {
      if (await NetworkInfoService().isConnected) {
        final userDoc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();

        // extract the courses data from firbase docs
        if (userDoc.exists && userDoc.data() != null) {
          log("::::: Success get user data");
          final user = UserModel.fromMap(userDoc.data()!, userDoc.id);
          user.uid = uid;
          return user;
        }
      } else {
        AppHelper.showToastSnackBar(message: "You have not internet");
      }
    } on FirebaseException catch (e) {
      log(' ????? Error: ${e.message}');
      AppHelper.showToastSnackBar(message: AppHelper.handleFirebaseException(e), isError: true);
    } catch (e) {
      log(' ????? Error: $e');
      AppHelper.showToastSnackBar(message: "Unexpected error!, try again.", isError: true);
    }
    return null;
  }
  
  static void listenToUserInfoById({
    required String? uid,
    void Function(UserModel data)? onData,
  }) {
    if (uid != null) {
      log("::::::::::: Before");
      final snapshot =
          FirebaseFirestore.instance.collection('users').doc(uid).snapshots();
      log("::::::::::: After");

      snapshot.listen((event) {
        try {
          if (event.data() != null) {
            final user = UserModel.fromMap(event.data()!, event.id);
            user.uid = uid;
            onData?.call(user);
          }
        } catch (e) {
          log(' ????? Error inside listenToUserInfoById: $e');
        }
      }, onError: (error) => log(' ????? Error in listenToUserInfoById: $error'));
    }
  }

  // ================= End Model Functions =======================
// ===================================================================== //
}
