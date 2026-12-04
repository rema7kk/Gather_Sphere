import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:gather_sphere/features/main/screens/home_screen.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../common/enums/user_type_enum.dart';
import '../../../common/models/user_model.dart';
import '../../../core/services/firebase_storage_service.dart';
import '../../../helpers/app_helper.dart';
import '../../../helpers/pref_helper.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';

class CreateEventController extends GetxController {
  final RxBool isLoading = false.obs;
  final loadingController = Get.find<LoadingController>();
  
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController neighborController = TextEditingController();
  TextEditingController desiredParticipanstNumberController = TextEditingController();
  // TextEditingController confirmPsswordController = TextEditingController();
  RxString accountType = "".obs;
  RxString selectedCity = "".obs;
  Rx<DateTime?> startDate = Rx(null);
  Rx<DateTime?> endDate = Rx(null);

  // قائمة الصور المختارة
  var selectedPictures = <String>[].obs;

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    neighborController.dispose();
    desiredParticipanstNumberController.dispose();
    // confirmPsswordController.dispose();
    super.onClose();
  }

  // فتح معرض الصور واختيار الصور
  Future<void> pickImages() async {
    try {
      final ImagePicker picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage();
      if (images.isNotEmpty) {
        selectedPictures.addAll(images.map((image) => image.path).toList());
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to pick images: $e");
    }
  }

  // حذف صورة من القائمة
  void removeImage(int index) {
    if (index >= 0 && index < selectedPictures.length) {
      selectedPictures.removeAt(index);
    }
  }

  Future<List<String>> uploadEventImages() async {
    if (selectedPictures.isEmpty) return [];

    final List<String> imageUrls = await FirebaseStorageService.uploadMultipleImages(
      selectedPictures.map((image) => File(image)).toList(),
      'events/images',
    );

    return imageUrls;
  }


  // دالة لرفع البيانات إلى Firebase
  Future<void> submitCreateEventButton({EventModel? editEvent}) async {
    try {
      log(':::::::: Upload event');
      
      final currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      if (!(formKey.currentState?.validate() ?? false)) return;      
      
      isLoading(true);
      if (editEvent != null) {
        await updateEvent(currentUserId: currentUserId, eventId: editEvent.docId);
      } else {
        await createEvent(currentUserId);
      }
      log('::::::::: Edit event: ${editEvent?.docId}');
    } catch (e) {
      Get.snackbar("Error", "Failed to upload event: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> createEvent(String currentUserId) async {
    // رفع الصور إلى Firebase Storage
    // final List<String> imageUrls = await uploadEventImages();

    // إنشاء eventModel من البيانات المدخلة
    final event = EventModel(
      title: titleController.text.trim(),
      description: descController.text.trim(),
      desiredParticipanstNumber: int.parse(desiredParticipanstNumberController.text.trim()),
      city: selectedCity.value,
      neighbor: neighborController.text.trim(),
      startDate: startDate.value!,
      endDate: endDate.value!,
      // pictures: imageUrls,
      createdAt: DateTime.now(),
      userId: currentUserId,
    );

    // رفع البيانات إلى Firebase
    await FirebaseFirestore.instance.collection('events').add(event.toMap());
    Get.back(result: true);

    AppHelper.showToastSnackBar(message: "Event added successfully!", isSuccess: true);
  }
  
  Future<void> updateEvent({required String currentUserId, required String eventId}) async {
    // رفع الصور إلى Firebase Storage
    // final List<String> imageUrls = await uploadEventImages();

    // إنشاء eventModel من البيانات المدخلة
    final event = EventModel(
      docId: eventId,
      title: titleController.text.trim(),
      description: descController.text.trim(),
      desiredParticipanstNumber: int.parse(desiredParticipanstNumberController.text.trim()),
      city: selectedCity.value,
      neighbor: neighborController.text.trim(),
      startDate: startDate.value!,
      endDate: endDate.value!,
      // pictures: imageUrls,
      createdAt: DateTime.now(),
      userId: currentUserId,
    );

    // رفع البيانات إلى Firebase
    await FirebaseFirestore.instance.collection('events').doc(eventId).update(event.toMap());
    Get.back(result: true);

    AppHelper.showToastSnackBar(message: "Event updated successfully!", isSuccess: true);
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      final confirm = await AppHelper.showConfirmationDialog(body: 'Are you sure you want to delete this event?');
      if (confirm != true) return;
      
      await FirebaseFirestore.instance.collection('events').doc(eventId).delete();
      Get.back(result: true);
      AppHelper.showToastSnackBar(message: "Event deleted successfully!", isSuccess: true);
    } catch (e) {
      Get.snackbar("Error", "Failed to delete event: $e");
    }
  }
}