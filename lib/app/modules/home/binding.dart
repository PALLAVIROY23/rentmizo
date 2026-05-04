import 'package:get/get.dart';
import '../maintenance/controller.dart';
import '../payments/controller.dart';
import 'controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<PaymentsController>(
      () => PaymentsController(),
    );
    Get.lazyPut<MaintenanceController>(
      () => MaintenanceController(),
    );
  }
}
