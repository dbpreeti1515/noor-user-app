import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';

// class NotificationScreenController extends GetxController {
//   var allNotification = false.obs;
//   var chatNotification = false.obs;
// }

class NotificationScreenController extends GetxController
    with WidgetsBindingObserver {
  // ---------------- State ----------------
  final RxBool allNotification = false.obs;
  final RxBool chatNotification = false.obs;

  final RxBool isUpdatingAllNotification = false.obs;
  final RxBool isUpdatingChatNotification = false.obs;

  final RxBool isNotificationPermissionGranted = false.obs;
  final RxString permissionMessage = ''.obs;

  late final ProfileRepo profileRepo;
  late final UserPreferences userPreferences;

  NotificationScreenController({
    ProfileRepo? profileRepo,
    UserPreferences? userPreferences,
  }) {
    this.profileRepo = profileRepo ?? ProfileRepo();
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
    if (isUpdatingChatNotification.value) return; // 🔒 lock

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

    /// ❌ Permission revoked → force backend false
    if (!isNotificationPermissionGranted.value) {
      if (allNotification.value || chatNotification.value) {
        allNotification.value = false;
        chatNotification.value = false;
        await updateNotificationSettings();
      }
      return;
    }

    /// ✅ Permission granted
    /// 🔥 Auto-enable ONLY if user NEVER managed settings
    final hasUserManaged = await hasUserManagedNotifications();
    if (!hasUserManaged && !allNotification.value && !chatNotification.value) {
      allNotification.value = true;
      chatNotification.value = true;
      await updateNotificationSettings();
    }
  }

  // ---------------- API ----------------

  // Future<void> getNotificationSettings() async {
  //   try {
  //     ApiResponseHandler.handleResponse(
  //       response: await profileRepo.getNotificationSettings(),
  //       context: L10n.navigatorKey.currentContext!,
  //       onSuccess: (message, response) {
  //         log(response.data.toString());
  //         allNotification.value = response.data['allNotification'] ?? false;
  //         chatNotification.value = response.data['chatNotification'] ?? false;
  //       },
  //     );
  //   } catch (e) {
  //     log('Error getting notification settings: $e');
  //   }
  // }

  Future<bool> updateNotificationSettings() async {
    try {
      final Map<String, bool> data = {
        ApiParams.key.allNotification: allNotification.value,
        ApiParams.key.chatNotification: chatNotification.value,
      };
      bool loginSuccess = false;
      loginSuccess = ApiResponseHandler.handleResponse(
        response: await profileRepo.updateNotificationSettings(data),
        context: L10n.navigatorKey.currentContext!,
        onSuccess: (message, response) async {},
      );
      return loginSuccess;
    } catch (e) {
      return false;
    } finally {}
  }

  // ---------------- Lifecycle ----------------

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    // getNotificationSettings().then((_) {
    //   syncPermissionWithBackend();
    // });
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
