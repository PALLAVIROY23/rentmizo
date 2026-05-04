import 'package:get/get.dart';
import '../maintenance/controller.dart';
import '../messagelist/controller.dart';
import '../payments/controller.dart';
import 'controller.dart';

class TenantBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TenantController>(
      () => TenantController(),
    );
    Get.lazyPut<PaymentsController>(
      () => PaymentsController(),
    );
    Get.lazyPut<MaintenanceController>(
      () => MaintenanceController(),
    );
    Get.lazyPut<MessageslistController>(
      () => MessageslistController(),
    );
  }
}
