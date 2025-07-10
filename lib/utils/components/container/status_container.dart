import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';

class StatusContainer extends StatelessWidget {
  final String? title;
  final Color? textColor;
  final Color? containerColor;
  const StatusContainer({
    super.key,
    this.title,
    this.textColor,
    this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: MyMontserratText(
        text: title.toString(),
        color: textColor,
        fontSize: mq.width * .035,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
