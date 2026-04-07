import 'package:seer_app/features/common/notification/models/notification_model.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class NotificationRepo {
  Future<List<NotificationModel>> getNotifications() async {
    // Simulating API delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      NotificationModel(
        title: "Order Placed Successfully",
        description:
            "Your order #12345 has been placed successfully and is being processed.",
        icon: AppSvg.alertNotify,
        time: "2 mins ago",
      ),
      NotificationModel(
        title: "New Message from Seller",
        description:
            "You have received a new message regarding your inquiry about Sample Product.",
        icon: AppSvg.alertNotify,
        time: "1 hour ago",
      ),
      NotificationModel(
        title: "Order Delivered",
        description:
            "Great news! Your order #12340 has been delivered. Enjoy your purchase!",
        icon: AppSvg.alertNotify,
        time: "5 hours ago",
      ),
      NotificationModel(
        title: "Price Drop Alert",
        description:
            "A product in your wishlist has a price drop. Check it out now!",
        icon: AppSvg.alertNotify,
        time: "Yesterday",
      ),
      NotificationModel(
        title: "Account Security Update",
        description:
            "Your password was successfully changed. If this wasn't you, please contact support.",
        icon: AppSvg.alertNotify,
        time: "2 days ago",
      ),
    ];
  }
}




