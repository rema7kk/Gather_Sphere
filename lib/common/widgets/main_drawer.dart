
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/features/event/screens/user_events_screen.dart';
import 'package:gather_sphere/features/main/screens/settings_screen.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/event/screens/participant_events_screen.dart';
import '../../features/main/screens/display_orgnizers_screen.dart';
import '../../helpers/app_helper.dart';
import '../../helpers/pref_helper.dart';
import '../enums/user_type_enum.dart';


class MainDrawer extends StatefulWidget {
  const MainDrawer({super.key});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  RxString selectedLang = "ar".obs;
  RxBool allowNotification = true.obs;
  // final localeController = Get.find<AppLocaleController>();

  @override
  void initState() {
    super.initState();
    // selectedLang = localeController.language.languageCode.obs;
    // selectedLang = RxString(PrefHelper.getLangCode());
    // allowNotification = PrefHelper.isNotificationEnabled().obs;
  }

  Widget buildListTile(
    String text,
    IconData icon,
    void Function()? tapHandler, {
    Color? textColor,
    Color? iconColor,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? Get.theme.iconTheme.color,
      ),
      title: Text(
        text.tr,
        style: Get.textTheme.titleMedium?.copyWith(
          color: textColor,
        ),
      ),
      onTap: tapHandler,
    );
  }

  Widget buildRadioListTile({
    required String title,
    required String value,
    required String? groupValue,
    required void Function(String?)? onChanged,
  }) {
    return RadioListTile(
      title: Text(title.tr),
      value: value,
      // activeColor: Get.theme.primaryColor,
      groupValue: groupValue,
      onChanged: onChanged,
      visualDensity: const VisualDensity(vertical: -3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back)),
                  
                  // -- notifications choice              
                  buildListTile("Settings", Remix.settings_4_line, () {
                    Get.to(() => const SettingsScreen());
                  }),
                  const Divider(indent: 30, endIndent: 30),

                  if (PrefHelper.getUserType() != UserTypeEnum.admin)
                    buildListTile("Your Events", Remix.task_line, () {
                      final userType = PrefHelper.getUserType();
                      if (userType == UserTypeEnum.participant) {
                        Get.to(() => const ParticipantEventsScreen());
                      } else if (userType == UserTypeEnum.orginaizer) {
                        Get.to(() => const UserEventsScreen());
                      }
                    }),

                  if (PrefHelper.getUserType() == UserTypeEnum.admin)
                    buildListTile("Orginizers", Icons.people_outline, () {
                      Get.to(() => const DisplayOrgnizersScreen());
                    }),
                ],
              ),
            ),

            // -- logout button
            SliverFillRemaining(
              // fillOverscroll: true,
              hasScrollBody: false,
              child: Container(
                alignment: AlignmentDirectional.bottomStart,
                padding: const EdgeInsets.only(bottom: 20),
                child: buildListTile(
                  "Log out",
                  Icons.logout,
                  () async {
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
                  textColor: Colors.red,
                  iconColor: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
