import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_images.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? currentLocation;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final void Function()? notificationTap;
  final void Function()? profileTap;

  const TransparentAppBar({
    super.key,
    this.currentLocation,
    this.onBackTap,
    this.onCartTap,
    this.notificationTap,
    this.profileTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false, // Prevent default back button
      flexibleSpace: Padding(
        padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
        child: Row(
          children: [
            // Optional Back Button
            Icon(Icons.location_on, size: 30), const SizedBox(width: 8),
            // Location Info
            Expanded(
              child: InkWell(
                onTap: () {
                  // Change location logic here
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Your Location ▼',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      currentLocation ?? 'Location Not Found',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            // Cart Icon
            Row(
              spacing: 5,
              children: [
                InkWell(
                  onTap: notificationTap,
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 1, color: Colors.grey.shade400),
                    ),
                    child: Image.asset(AppImages.notification),
                  ),
                ),
                InkWell(
                  onTap: profileTap,
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 1, color: Colors.grey.shade400),
                    ),
                    child: Image.asset(AppImages.profileCircle),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 30);
}
