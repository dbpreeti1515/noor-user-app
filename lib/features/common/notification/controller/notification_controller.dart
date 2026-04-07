import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/features/common/notification/models/notification_model.dart';
import 'package:seer_app/features/common/notification/repository/notification_repo.dart';

class NotificationController extends GetxController {
  final NotificationRepo _repo = NotificationRepo();

  var isLoading = false.obs;
  var notificationList = <NotificationModel>[].obs;

  final RefreshController refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications({bool isRefresh = false}) async {
    try {
      if (!isRefresh) {
        isLoading.value = true;
      }

      final results = await _repo.getNotifications();
      notificationList.assignAll(results);

      if (isRefresh) {
        refreshController.refreshCompleted();
      }
    } catch (e) {
      refreshController.refreshFailed();
      Get.snackbar("Error", "Failed to load notifications");
    } finally {
      isLoading.value = false;
    }
  }

  void onRefresh() async {
    await fetchNotifications(isRefresh: true);
  }

  @override
  void onClose() {
    refreshController.dispose();
    super.onClose();
  }
}




