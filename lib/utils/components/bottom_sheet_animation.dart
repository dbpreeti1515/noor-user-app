import 'package:flutter/material.dart';

class BottomSheetAnimation {
  static AnimationController getFadeAnimationController(TickerProvider vsync) {
    return AnimationController(
        vsync: vsync,
        duration: const Duration(milliseconds: 300),
        reverseDuration: const Duration(milliseconds: 300));
  }
}

Future<T?> showCustomModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  ShapeBorder? shape,
  Color? backgroundColor,
}) {
  return showModalBottomSheet<T>(
    context: context,
    builder: builder,
    isScrollControlled: isScrollControlled,
    shape: shape,
    backgroundColor: backgroundColor,
    transitionAnimationController: AnimationController(
      vsync: Navigator.of(context),
      duration: const Duration(milliseconds: 400),
      reverseDuration: const Duration(milliseconds: 400),
    ),
  );
}
