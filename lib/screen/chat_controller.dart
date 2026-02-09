import 'package:demoproject1/database/database.dart';
import 'package:demoproject1/model/chat_modal.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChatController extends GetxController {
  var messages = <ChatMessage>[].obs;
  DatabaseHelper helper = DatabaseHelper.instance;
  final TextEditingController textEditingController = TextEditingController();
  final Rx<bool> isTyping = false.obs;

  @override
  void onInit() {
    fetchFromDataBase();
    textEditingController.addListener(() {
      isTyping.value = textEditingController.text.isNotEmpty;
    });

    super.onInit();
  }

  Future<void> fetchFromDataBase() async {
    try {
      final res = await helper.fetchData();
      messages.assignAll(res);
      debugPrint('----------------fetchFromDataBase------${res}');
    } catch (e) {
      debugPrint('----------------e-------${e.toString()}');
    }
  }

  Future<void> insertDatabase(String text) async {
    try {
      if (text.trim().isEmpty) return;
      final res = ChatMessage(
        text: text.toString(),
        messageType: 'text',
        timeStamp: DateTime.now().toString(),
        isSent: true,
      );
      await helper.insertData(res);
      textEditingController.clear();
      await fetchFromDataBase();
    } catch (e) {
      debugPrint('--------------e-------${e.toString()}');
    }
  }


  Future<void> insertImageFromGallery() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final res = ChatMessage(
          text: '',
          messageType: 'image',
          timeStamp: DateTime.now().toString(),
          isSent: true,
          imagePath: image.path,
        );
        await helper.insertData(res);
        await fetchFromDataBase();
      }
    } catch (e) {
      debugPrint('---------------e-------${e.toString()}');
    }
  }

  Future<void> delete() async {
    try {
      await helper.deleteData();
      await fetchFromDataBase();
    } catch (e) {
      debugPrint('----------------e-------${e.toString()}');
    }
  }
}
