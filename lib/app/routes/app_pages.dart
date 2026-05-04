import 'package:get/get.dart';

import '../../auth/login/binding.dart';
import '../../auth/login/view.dart';
import '../../auth/otp/binding.dart';
import '../../auth/otp/view.dart';
import '../../auth/signup/binding.dart';
import '../../auth/signup/view.dart';
import '../modules/maintenance/binding.dart';
import '../modules/maintenance/view.dart';
import '../modules/message/binding.dart';
import '../modules/message/view.dart';
import '../modules/messagechat/binding.dart';
import '../modules/messagechat/view.dart';
import '../modules/messagelist/binding.dart';
import '../modules/messagelist/view.dart';
import '../modules/payments/binding.dart';
import '../modules/payments/view.dart';
import '../modules/role/binding.dart';
import '../modules/role/view.dart';
import '../modules/tenant/binding.dart';
import '../modules/tenant/view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.ROLE;

  static final routes = [
    GetPage(
      name: _Paths.ROLE,
      page: () => const RoleView(),
      binding: RoleBinding(),
    ),
    GetPage(
      name: _Paths.TENANT_HOME,
      page: () => const TenantView(),
      binding: TenantBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENTS,
      page: () => const PaymentsView(),
      binding: PaymentsBinding(),
    ),
    GetPage(
      name: _Paths.MAINTENANCE,
      page: () => const MaintenanceView(),
      binding: MaintenanceBinding(),
    ),
    GetPage(
      name: _Paths.MESSAGE,
      page: () => const MessageView(),
      binding: MessageBinding(),
    ),
    GetPage(
      name: _Paths.MESSAGELIST,
      page: () => const MessagelistView(),
      binding: MessagelistBinding(),
    ),
    GetPage(
      name: _Paths.MESSAGECHAT,
      page: () => const MessagechatView(),
      binding: MessagechatBinding(),
    ),
  ];
}
