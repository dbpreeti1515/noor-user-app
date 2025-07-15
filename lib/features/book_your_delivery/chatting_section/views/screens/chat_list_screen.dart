import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(title: 'Chat'),
      body: Center(
        child: GestureDetector(
          onTap: () {
            context.pushNamed(RouteConstants.chatDetails);
          },
          child: Container(
            height: mq.height * .1,
            // width: mq.width * .2,
            color: AppColor.redIcon,
            child: MyMontserratText(
              text: 'No Avialable Chat',
              color: AppColor.textColor,
              fontWeight: FontWeight.w300,
              fontSize: mq.width * .05,
            ),
          ),
        ),
      ),
    );
  }
}
