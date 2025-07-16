import 'package:flutter/material.dart';

import 'package:seer_app/features/book_your_delivery/chatting_section/views/widgets/chat_tile.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';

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

      body: Padding(
        padding: EdgeInsets.all(mq.width * .01),
        child: ListView(
          children: [
            ChatTile(
              onTap: () {},
              name: 'Cameron Williamson',
              message: 'Lorem ipsum dolor sit amet, consectetur adip...',
              time: '08:30 AM',
              imageUrl: 'https://randomuser.me/api/portraits/men/31.jpg',
            ),
            ChatTile(
              onTap: () {},
              name: 'Robert Fox',
              message: 'Lorem ipsum dolor sit amet, consectetur...',
              time: '08:30 AM',
              imageUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
            ),
          ],

        ),
      ),
    );
  }
}
