import 'package:demoproject1/screen/chat_controller.dart';
import 'package:demoproject1/widgets/label.dart';
import 'package:flutter/material.dart';

import 'gap.dart';

class appBar extends StatelessWidget {
  final ChatController chatController;
  const appBar({
    super.key,
    required this.chatController,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.black,
      title: Row(
        children: [
          Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
          Gap(
            width: 5,
          ),
          SizedBox(
            width: 50,
            height: 50,
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/user.png'),
            ),
          ),
          Gap(
            width: 5,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Label(
                text: 'Gagan Singh',
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
              Label(
                text: 'Local Time 4:52 am',
                fontWeight: FontWeight.w400,
                fontSize: 9,
              ),
              Label(
                text: 'Last Seen on Nov 26 2026',
                fontWeight: FontWeight.w400,
                fontSize: 10,
              ),
            ],
          )
        ],
      ),
      actions: [
        Row(
          children: [
            Icon(Icons.call_outlined, color: Colors.white),
            Gap(
              width: 5,
            ),
            Icon(Icons.videocam_outlined, color: Colors.white),
            Gap(
              width: 5,
            ),
            PopupMenuButton(
              icon: Icon(Icons.more_vert, color: Colors.white),
              onSelected: (value) {
                if (value == 1) {
                  chatController.delete();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 1,
                  child: Text("Delete"),
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}