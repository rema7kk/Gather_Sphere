import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../common/widgets/app_primary_button.dart';


class AppHelper {  
  static Widget appLoader() {
    return const SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        color: Colors.white,
        strokeWidth: 2,
      ),
    );
  }

  static String handleFirebaseException(FirebaseException e) {
    if (e.code == 'weak-password') {
      return 'Password is To weak...'.tr;
    } else if (e.code == 'email-already-in-use') {
      return "The account already exists for that email.".tr;
    } else if (e.code == 'user-not-found') {
      return "No user found for that email.".tr;
    } else if (e.code == 'wrong-password') {
      return "Invalid password or email.".tr;
    } else {
      return "Oops! Some thing error! check your data and try again.".tr;
    }
  }

  static Future<bool> pickDateAndTime(
    Rx<DateTime?> date, {
    bool pickTime = false,
    DateTime? firstDate,
  }) async {
    final DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: date.value ?? firstDate,
      firstDate: firstDate ?? DateTime(1950),
      lastDate: DateTime(2100),
      locale: const Locale('en'),
    );

    if (pickedDate != null) {
      TimeOfDay time = TimeOfDay.now();

      if (pickTime) {
        // Pick Time
        TimeOfDay? pickedTime = await showTimePicker(
          context: Get.context!,
          initialTime: TimeOfDay.fromDateTime(date.value ?? DateTime.now()),
          initialEntryMode: TimePickerEntryMode.input,
        );

        if (pickedTime != null) {
          time = pickedTime;
        }
      } 
      date.value = DateTime(pickedDate.year, pickedDate.month, pickedDate.day,
        time.hour, time.minute, DateTime.now().second);
      
      return true;
    }
    return false;
  }

  static Future<void> pickTime(Rx<TimeOfDay?> time, [TimeOfDay? initialTime]) async {
    // Pick Time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: Get.context!,
      initialTime: time.value ?? initialTime ?? TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.input,
    );

    if (pickedTime != null) {
      time.value = TimeOfDay(hour: pickedTime.hour, minute: pickedTime.minute);
    }
  }

  /* -- ============================ START DIALOGs =============================== -- */
  static Future<bool?> showConfirmationDialog({
    String title = "Confirmation",
    required String body,
    String? yesBtnText,
    String? noBtnText,
    Color? yesBtnColor,
    Color? noBtnColor,
    bool showNoBtn = true,
  }) async {
    return await showDialog<bool>(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title, textAlign: TextAlign.center),
          content: Text(body, textAlign: TextAlign.center),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            // Close the dialog
            if (showNoBtn)
              Container(
                height: 35,
                constraints: const BoxConstraints(minWidth: 100),
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
                  child: Text(noBtnText ?? 'No', style: TextStyle(color: noBtnColor)) ,
                ),
              ),

            // Yes Button
            AppPrimaryButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).pop(true),
              text: yesBtnText ?? 'Yes',
              btnColor: yesBtnColor,
              height: 35,
              constraints: const BoxConstraints(minWidth: 100),
            ),
          ],
        );
      },
    );
  }
  
  static Future<bool?> showResultDialog({required String title, required String desc}) {
    return AppHelper.showConfirmationDialog(
      title: title,
      body: desc,
      // yesBtnColor: ,
      yesBtnText: 'Ok',
      showNoBtn: false,
    );
  }

  static Future<bool?> showReLoginDialog() {
    return AppHelper.showConfirmationDialog(
      title: 'Login required',
      body: 'You must log in again.\nPlease log in again.',
      // body: 'You must log in again because your account was opened from another device or there is an unknown error.\nPlease log in again.',
      yesBtnColor: Colors.red,
      yesBtnText: 'Ok',
      showNoBtn: false,
    );
  }



  /* -- ============================ START SNACK-BARS =============================== -- */
  static showToastSnackBar({
    required String message,
    bool isError = false,
    bool isSuccess = false,
  }) {
    final context = Get.context;
    if (context != null) {
      final snackBar = SnackBar(
        content: Text(message.tr, style: const TextStyle(color: Colors.white)),
        backgroundColor: isError ? Colors.red : isSuccess? Colors.green : Colors.grey[800],
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        showCloseIcon: true,
        closeIconColor: Colors.white,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  /* -- ============================ END SNACK-BARS =============================== -- */
}
