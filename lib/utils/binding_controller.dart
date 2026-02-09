import 'package:demoproject1/screen/chat_controller.dart';
import 'package:get/get.dart';

class ControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ChatController());
  }
}
