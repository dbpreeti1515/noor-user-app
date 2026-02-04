import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/enum.dart';
import 'app_debounce.dart';

final AppDebouncer _debouncer = AppDebouncer(milliseconds: 500);

class AppSnackBar {
  static void showSnackbar({
    required BuildContext context,
    required String title,
    String message = '',
    SnackbarType type = SnackbarType.success, // Default type is success
  }) {
    // final width = MediaQuery.of(context).size.width;
    // final height = MediaQuery.of(context).size.height;
    final sizer = AppSizer(context);
    // Determine the color and icon based on the type
    Color getColor(SnackbarType type) {
      switch (type) {
        case SnackbarType.error:
          return Colors.red;
        case SnackbarType.warning:
          return Colors.orange;
        case SnackbarType.info:
          return Colors.blue;
        default: // Success
          return Colors.green;
      }
    }

    IconData getIcon(SnackbarType type) {
      switch (type) {
        case SnackbarType.error:
          return CupertinoIcons.xmark_circle;
        case SnackbarType.warning:
          return CupertinoIcons.exclamationmark_triangle;
        case SnackbarType.info:
          return CupertinoIcons.info;
        default: // Success
          return CupertinoIcons.checkmark_circle;
      }
    }

    OverlayEntry? overlayEntry;

    final snackBarContent = IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Leading Colored Bar
          Container(
            width: sizer.w(20),
            constraints: BoxConstraints(
              minHeight: sizer.w(25), // Set your minimum height here (e.g., 50)
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(sizer.w(12)),
                topLeft: Radius.circular(sizer.w(12)),
              ),
              color: getColor(type),
            ),
          ),
          SizedBox(width: sizer.w(8)),
          // Icon
          Center(child: Icon(getIcon(type), color: getColor(type))),
          SizedBox(width: sizer.w(10)),
          // Title and Message
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: sizer.w(16)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: sizer.w(14),
                      fontWeight: FontWeight.w800,
                      color: getColor(type),
                    ),
                  ),
                  // Message (conditionally rendered)
                  if (message.isNotEmpty) ...[
                    SizedBox(height: sizer.h(2)), // Small gap
                    Text(
                      message,
                      style: TextStyle(
                        fontSize: sizer.w(12),
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          // Close Icon
          Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
            child: GestureDetector(
              onTap: () {
                overlayEntry?.remove();
                overlayEntry = null;
              },
              child: Icon(Icons.cancel, size: sizer.w(20), color: Colors.grey),
            ),
          ),
        ],
      ),
    );

    final overlay = Overlay.of(context);
    overlayEntry = OverlayEntry(
      builder:
          (context) => Positioned(
            top:
                MediaQuery.of(context).padding.top +
                sizer.h(20), // Adjust this value to show at the top
            left: sizer.w(20),
            right: sizer.w(20),
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(sizer.w(12)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: sizer.w(12),
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: snackBarContent,
              ),
            ),
          ),
    );

    // Insert the overlay entry
    overlay.insert(overlayEntry!);

    // Remove the overlay after the snackbar duration
    Future.delayed(Duration(seconds: 3), () {
      if (overlayEntry != null) {
        overlayEntry!.remove();
        overlayEntry = null;
      }
    });
  }

  static void showToast({
    String message = 'Something went wrong. Please try again later.',
  }) {
    _debouncer.run(() {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.grey.shade900,
        textColor: Colors.white,
        fontSize: AppSizer.width * 0.03,
      );
    });
  }
}
