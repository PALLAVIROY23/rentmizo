import 'package:get/get.dart';

import 'controller.dart';

class MessagelistBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessageslistController>(
      () => MessageslistController(),
    );
  }
}
