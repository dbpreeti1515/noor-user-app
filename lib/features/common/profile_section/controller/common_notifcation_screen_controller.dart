import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/profile_section/models/notification_model.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

// Controller managing notification settings, permissions, and synchronization with backend
class CommonNotificationScreenController extends GetxController
    with WidgetsBindingObserver {
  //------------------------------------------properties----------------------------------
  late final ProfileRepo profileRepo;
  late final UserPreferences userPreferences;

  CommonNotificationScreenController({
    ProfileRepo? profileRepo,
    UserPreferences? userPreferences,
  }) {
    this.profileRepo = profileRepo ?? ProfileRepo();
    this.userPreferences = userPreferences ?? UserPreferences();
  }

  //------------------------------------------variables & observables---------------------
  final RxBool allNotification = false.obs;
  final RxBool chatNotification = false.obs;
  final RxBool isUpdatingAllNotification = false.obs;
  final RxBool isUpdatingChatNotification = false.obs;
  final RxBool isNotificationPermissionGranted = false.obs;
  final RxString permissionMessage = ''.obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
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

  //------------------------------------------ui related methods--------------------------
  Future<void> toggleAllNotification(bool value) async {
    if (!isNotificationPermissionGranted.value) {
      return;
    }
    if (isUpdatingAllNotification.value) {
      return;
    }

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
    if (!isNotificationPermissionGranted.value) {
      return;
    }
    if (isUpdatingChatNotification.value) {
      return;
    }

    isUpdatingChatNotification.value = true;
    try {
      chatNotification.value = value;
      await markUserManagedNotifications();
      await updateNotificationSettings();
    } finally {
      isUpdatingChatNotification.value = false;
    }
  }

  Future<void> openNotificationSettings() async {
    await openAppSettings();
  }

  //------------------------------------------business logic functions--------------------
  Future<bool> hasUserManagedNotifications() async {
    return await userPreferences.getUserManagedNotifications();
  }

  Future<void> markUserManagedNotifications() async {
    await userPreferences.setUserManagedNotifications(true);
  }

  Future<void> checkNotificationPermission() async {
    final status = await Permission.notification.status;
    isNotificationPermissionGranted.value = status.isGranted;
    permissionMessage.value =
        status.isGranted ? '' : L10n.tr.notificationPermissionMessage;
  }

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

  //------------------------------------------api call functions--------------------------
  Future<void> getNotificationSettings() async {
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await profileRepo.getNotifications(),
        onSuccess: (message, response) {
          final model = NotificationModel.fromJson(response.data);
          allNotification.value = model.allNotifications ?? false;
          chatNotification.value = model.chatNotifications ?? false;
        },
      );
    } catch (e) {
      debugPrint("API Error: getNotificationSettings | $e");
    }
  }

  Future<bool> updateNotificationSettings() async {
    try {
      final Map<String, bool> data = {
        ApiParams.key.allNotification: allNotification.value,
        ApiParams.key.chatNotification: chatNotification.value,
      };
      bool status = ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await profileRepo.updateNotificationSettings(data),
        onSuccess: (message, response) async {
          getNotificationSettings();
        },
      );
      return status;
    } catch (e) {
      debugPrint("API Error: updateNotificationSettings | $e");
      return false;
    }
  }
}










