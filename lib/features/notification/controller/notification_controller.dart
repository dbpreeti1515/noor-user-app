import 'package:get/get.dart';
import 'package:seer_app/features/notification/models/notification_model.dart';
import 'package:seer_app/features/notification/repository/notification_repo.dart';

class NotificationController extends GetxController {
  final NotificationRepo _repo = NotificationRepo();

  var isLoading = false.obs;
  var notificationList = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      final results = await _repo.getNotifications();
      notificationList.assignAll(results);
    } catch (e) {
      // Handle error accordingly
      Get.snackbar("Error", "Failed to load notifications");
    } finally {
      isLoading.value = false;
    }
  }
}
