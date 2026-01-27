import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class StatusContainer extends StatelessWidget {
  final String? title;
  final Color? textColor;
  final Color? containerColor;
  final double? radius;
  final double? fontSize;
  const StatusContainer({
    super.key,
    this.title,
    this.textColor,
    this.containerColor,
    this.radius,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: sizer.w(15),
        vertical: sizer.w(5),
      ),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(radius ?? sizer.w(9)),
      ),
      child: MyMontserratText(
        text: title.toString(),
        color: textColor,
        fontSize: fontSize ?? sizer.w(12),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
