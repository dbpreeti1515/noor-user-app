import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/company_driver/data/repositories/notification_repository.dart';
import 'package:seer_app/features/company_driver/profile/models/notification_model.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

class NotificationScreenController extends GetxController
    with WidgetsBindingObserver {
  // ---------------- State ----------------
  final RxBool allNotification = false.obs;
  final RxBool chatNotification = false.obs;

  final RxBool isUpdatingAllNotification = false.obs;
  final RxBool isUpdatingChatNotification = false.obs;

  final RxBool isNotificationPermissionGranted = false.obs;
  final RxString permissionMessage = ''.obs;

  late final NotificationRepository notificationRepo;
  late final UserPreferences userPreferences;

  NotificationScreenController({
    NotificationRepository? notificationRepo,
    UserPreferences? userPreferences,
  }) {
    this.notificationRepo = notificationRepo ?? NotificationRepository();
    this.userPreferences = userPreferences ?? UserPreferences();
  }

  // ---------------- User Preference Flag ----------------
  Future<bool> hasUserManagedNotifications() async {
    return await userPreferences.getUserManagedNotifications();
  }

  Future<void> markUserManagedNotifications() async {
    await userPreferences.setUserManagedNotifications(true);
  }

  // ---------------- User Toggles ----------------

  Future<void> toggleAllNotification(bool value) async {
    if (!isNotificationPermissionGranted.value) return;
    if (isUpdatingAllNotification.value) return;

    isUpdatingAllNotification.value = true;

    try {
      allNotification.value = value;
      await markUserManagedNotifications();
      await updateNotificationSettings();
    } finally {
      isUpdatingAllNotification.value = false;
    }
  }

  Future<void> toggleChatNotification(bool value) async {
    if (!isNotificationPermissionGranted.value) return;
    if (isUpdatingChatNotification.value) return;

    isUpdatingChatNotification.value = true;

    try {
      chatNotification.value = value;
      await markUserManagedNotifications();
      await updateNotificationSettings();
    } finally {
      isUpdatingChatNotification.value = false;
    }
  }

  // ---------------- Permission ----------------

  Future<void> checkNotificationPermission() async {
    final status = await Permission.notification.status;
    isNotificationPermissionGranted.value = status.isGranted;

    permissionMessage.value =
        status.isGranted
            ? ''
            : 'Notifications are disabled. Enable notification permission to receive alerts.';
  }

  Future<void> openNotificationSettings() async {
    await openAppSettings();
  }

  // ---------------- Sync Logic (CORE) ----------------

  Future<void> syncPermissionWithBackend() async {
    await checkNotificationPermission();

    if (!isNotificationPermissionGranted.value) {
      if (allNotification.value || chatNotification.value) {
        allNotification.value = false;
        chatNotification.value = false;
        await updateNotificationSettings();
      }
      return;
    }

    final hasUserManaged = await hasUserManagedNotifications();
    if (!hasUserManaged && !allNotification.value && !chatNotification.value) {
      allNotification.value = true;
      chatNotification.value = true;
      await updateNotificationSettings();
    }
  }

  Future<void> getNotificationSettings() async {
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await notificationRepo.getNotifications(),
        onSuccess: (message, response) {
          final model = NotificationModel.fromJson(response.data);
          allNotification.value = model.allNotifications ?? false;
          chatNotification.value = model.chatNotifications ?? false;
        },
      );
    } catch (e, stackTrace) {
      log('Error getting notification settings: $e', stackTrace: stackTrace);
    }
  }

  Future<bool> updateNotificationSettings() async {
    try {
      final Map<String, bool> data = {
        ApiParams.key.allNotification: allNotification.value,
        ApiParams.key.chatNotification: chatNotification.value,
      };
      bool loginSuccess = false;
      loginSuccess = ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await notificationRepo.updateNotificationSettings(data),
        onSuccess: (message, response) async {
          getNotificationSettings();
        },
      );
      return loginSuccess;
    } catch (e) {
      return false;
    } finally {}
  }

  // ---------------- Lifecycle ----------------

  @override
  void onInit() async {
    super.onInit();
    await Permission.notification.request();
    WidgetsBinding.instance.addObserver(this);
    getNotificationSettings().then((_) {
      syncPermissionWithBackend();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      syncPermissionWithBackend();
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
















