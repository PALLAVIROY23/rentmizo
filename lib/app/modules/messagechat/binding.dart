import 'package:get/get.dart';

import 'controller.dart';

class MessagechatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagechatController>(
      () => MessagechatController(),
    );
  }
}
