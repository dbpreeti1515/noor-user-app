import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';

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
    var mq = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: mq.width * .035,
        vertical: mq.width * .012,
      ),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(radius ?? mq.width * .02),
      ),
      child: MyMontserratText(
        text: title.toString(),
        color: textColor,
        fontSize: fontSize ?? mq.width * .028,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
