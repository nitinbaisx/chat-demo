import 'package:demoproject1/screen/chat_controller.dart';

import 'package:demoproject1/widgets/label.dart';
import 'package:demoproject1/utils/time_formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';

import '../widgets/app_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final chatController = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, kToolbarHeight),
          child: appBar(
            chatController: chatController,
          )),
      body: SafeArea(
        child: Stack(
          children: [
            Obx(() {
              return ListView.builder(
                padding: EdgeInsets.only(bottom: 80),
                itemCount: chatController.messages.length,
                itemBuilder: (context, index) {
                  var msg = chatController.messages[index];

                  return Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      padding: const EdgeInsets.all(8),
                      width: MediaQuery.of(context).size.width * 0.7,
                      decoration: BoxDecoration(
                        color: Color(0xFF075e54),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (msg.messageType == 'image' &&
                              msg.imagePath != null)
                            Image.file(
                              File(msg.imagePath!),
                              height: 200,
                              width: 200,
                              fit: BoxFit.cover,
                            ),
                          Label(
                            text: msg.text,
                            fontSize: 14,
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Label(
                              text: TimeFormatter.format(msg.timeStamp),
                              fontSize: 9,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),

            // input
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Obx(() {
                return Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.attach_file),
                      onPressed: () {
                        chatController.insertImageFromGallery();
                      },
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: TextField(
                          controller: chatController.textEditingController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: "Type here...",
                            hintStyle: TextStyle(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.camera_alt),
                      onPressed: () {},
                    ),
                    chatController.isTyping.value
                        ? InkWell(
                            onTap: () {
                              chatController.insertDatabase(
                                chatController.textEditingController.text,
                              );
                            },
                            borderRadius: BorderRadius.circular(50),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                color: Color(0xFF075e54),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          )
                        : Container(
                            width: 50, height: 50, child: Icon(Icons.mic)),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
