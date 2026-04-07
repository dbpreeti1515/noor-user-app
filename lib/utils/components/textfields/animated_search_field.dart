import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class AnimatedSearchField extends StatefulWidget {
  final List<String> hintTexts;
  final VoidCallback? onTap;
  final Widget? prefixIcon;
  final double? borderRadius;
  final Color? fillColor;
  final Color? hintTextColor;
  final double? hintSize;
  final FontWeight? hintWeight;
  final double? height;
  final double? contentPadding;

  const AnimatedSearchField({
    super.key,
    required this.hintTexts,
    this.onTap,
    this.prefixIcon,
    this.borderRadius,
    this.fillColor,
    this.hintTextColor,
    this.hintSize,
    this.hintWeight,
    this.height,
    this.contentPadding,
  });

  @override
  State<AnimatedSearchField> createState() => _AnimatedSearchFieldState();
}

class _AnimatedSearchFieldState extends State<AnimatedSearchField> {
  int _currentIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.hintTexts.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: widget.fillColor ?? AppColor.textFieldColor4,
          borderRadius: BorderRadius.circular(
            widget.borderRadius ?? sizer.w(9),
          ),
          border: Border.all(color: AppColor.textfieldColor, width: 0.4),
        ),
        padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.prefixIcon != null) ...[
              widget.prefixIcon!,
              SizedBox(width: sizer.w(10)),
            ],
            Expanded(
              child: ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (
                    Widget child,
                    Animation<double> animation,
                  ) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.0, 1.0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(opacity: animation, child: child),
                    );
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    key: ValueKey<int>(_currentIndex),
                    child: Text(
                      widget.hintTexts[_currentIndex],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.montserrat(
                        color: widget.hintTextColor ?? AppColor.borderColor,
                        fontSize: widget.hintSize ?? sizer.w(14),
                        fontWeight: widget.hintWeight ?? FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


