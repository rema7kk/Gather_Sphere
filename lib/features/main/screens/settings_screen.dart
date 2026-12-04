import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/labeled_input_field_widget.dart';
import 'package:gather_sphere/features/main/screens/profile_screen.dart';
import 'package:gather_sphere/features/main/widgets/setting_item_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';

import '../../../common/widgets/app_header.dart';
import '../../../helpers/app_helper.dart';
import '../../../helpers/pref_helper.dart';
import '../../auth/screens/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(
        // centerTitle: true,
        // title:
        text: 'Settings',
      ),

      body: ListView(
        padding: EdgeInsets.all(15.r),
        children: [
          SettingItemWidget(
            iconWidget: Icon(Remix.user_3_line),
            title: "Profile",
            onTap: () => Get.to(() => const ProfileScreen()),
          ),
          15.verticalSpace,
          
          SettingItemWidget(
            iconWidget: const Icon(Remix.logout_box_line, color: Colors.red),
            title: "Log out",
            showTrailingArrow: false,
            titleStyle: const TextStyle(color: Colors.red),
            onTap: () async {
              final result = await AppHelper.showConfirmationDialog(
                title: "Log out",
                body: 'Are you sure you want to log out?',
                yesBtnColor: Colors.red,
              );
              if (result == true) {
                PrefHelper.setUserType(null);
                Get.offAll(() => const LoginScreen());
                FirebaseAuth.instance.signOut();
                Get.reloadAll(force: true);
              }
            },
          ),
        ],
      ),
    );
  }

    Widget _buildGroupWidget({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          // border: Border.all(),
          // color: const Color.fromARGB(255, 210, 225, 250),
          color:const Color(0xFFF6F9FF),
          boxShadow: const [
            BoxShadow(color: Color(0x22191616), blurRadius: 9)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}