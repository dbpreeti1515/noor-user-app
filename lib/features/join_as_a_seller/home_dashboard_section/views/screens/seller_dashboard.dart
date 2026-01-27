import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/chatting_section/views/widgets/chat_tile.dart';
import 'package:seer_app/features/join_as_a_seller/home_dashboard_section/views/widgets/count_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

import '../../../../../utils/routes/route_constant.dart';

class SellerDashboard extends StatelessWidget {
  const SellerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: InkWell(
          onTap: () {
            context.pushNamed(RouteConstants.profile);
          },
          child: Row(
            children: [
              Container(
                width: mq.width * 0.12,
                height: mq.width * 0.12,
                decoration: BoxDecoration(shape: BoxShape.circle),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: mq.width * .025),
              MyMontserratText(
                text: L10n.tr.dashboard,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
        ),
        actionsPadding: EdgeInsets.all(mq.width * .05),
        actions: [
          InkWell(
            onTap: () {
              context.pushNamed(RouteConstants.emptyNotifications);
            },
            child: SizedBox(
              height: mq.width * .055,
              width: mq.width * .055,
              child: SvgPicture.asset(
                AppSvg.notification,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(mq.width * .04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: '${L10n.tr.welcomeBack}, Abdullah!',
                fontSize: mq.width * .046,
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: mq.width * .05),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CountContainer(
                    title: L10n.tr.totalDelivery,
                    count: '05',
                    color: AppColor.texthighlight.withAlpha((.1 * 255).round()),
                  ),
                  CountContainer(
                    title: L10n.tr.totalProduct,
                    count: '10',
                    color: AppColor.primaryColor3.withAlpha((.1 * 255).round()),
                  ),
                ],
              ),
              SizedBox(height: mq.width * .05),
              Card(
                elevation: 0.1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(mq.width * 0.025),
                ),
                child: Padding(
                  padding: EdgeInsets.all(mq.width * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.customerChat,
                        fontSize: mq.width * .037,
                        color: AppColor.shelterBlack,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: mq.width * .03),
                      ListView(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          ChatTile(
                            onTap: () {
                              context.pushNamed(RouteConstants.chatDetails);
                            },
                            name: 'Cameron Williamson',
                            message: 'Hey can you give me more information ',
                            time: 'Today 08:30 AM',
                            imageUrl:
                                'https://randomuser.me/api/portraits/men/31.jpg',
                          ),
                          ChatTile(
                            onTap: () {
                              context.pushNamed(RouteConstants.chatDetails);
                            },
                            name: 'Robert Fox',
                            message: 'Hey can you give me more information ',
                            time: 'Today 08:30 AM',
                            imageUrl:
                                'https://randomuser.me/api/portraits/women/65.jpg',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
