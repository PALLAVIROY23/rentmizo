import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FD),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildHeader(size),

            Transform.translate(
              offset: const Offset(0, 50),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: controller.primaryColor.withValues(alpha: 0.1),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    child: Obx(() => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      transitionBuilder: (child, anim) => SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.1, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                        child: FadeTransition(opacity: anim, child: child),
                      ),
                      child: controller.isOtpSent.value
                          ? _OtpSection(key: const ValueKey('otp'))
                          : _ContactSection(key: const ValueKey('contact')),
                    )),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Obx(() => Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 50, 24, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [controller.primaryColor, controller.gradientEnd],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: controller.primaryColor.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.5),
            ),
            child: Icon(
              controller.isLandlord ? Icons.business_rounded : Icons.home_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            controller.isLandlord ? 'Landlord Portal' : 'Tenant Portal',
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            controller.isOtpSent.value
                ? 'Enter the OTP sent to you'
                : 'Sign in to your account',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  controller.isLandlord ? 'Owner / Builder' : 'Renter / Resident',
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}

class _ContactSection extends GetView<LoginController> {
  const _ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Welcome Back 👋',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 1),
        const Text(
          'Sign in with your credentials',
          style: TextStyle(fontSize: 11.5, color: Color(0xFF6B7280), height: 1.4),
        ),
        const SizedBox(height: 14),
        const Text(
          'Email / Mobile Number',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 5),
        Obx(() => TextFormField(
          controller: controller.contactController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontSize: 13, color: Color(0xFF111827)),
          onChanged: (_) => controller.contactError.value = '',
          decoration: InputDecoration(
            hintText: 'e.g. john@email.com or 9876543210',
            hintStyle: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 12),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(
                Icons.person_outline_rounded,
                color: controller.contactError.value.isNotEmpty
                    ? const Color(0xFFDC2626)
                    : controller.primaryColor,
                size: 17,
              ),
            ),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: controller.primaryColor.withValues(alpha: 0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: controller.contactError.value.isNotEmpty
                    ? const Color(0xFFDC2626)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: controller.primaryColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFDC2626)),
            ),
          ),
        )),
        Obx(() => controller.contactError.value.isNotEmpty
            ? Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFDC2626), size: 12),
              const SizedBox(width: 4),
              Text(
                controller.contactError.value,
                style: const TextStyle(fontSize: 10.5, color: Color(0xFFDC2626)),
              ),
            ],
          ),
        )
            : const SizedBox.shrink()),
        const SizedBox(height: 10),
        const Text(
          'Password',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 5),
        Obx(() => TextFormField(
          controller: controller.passwordController,
          obscureText: !controller.isPasswordVisible.value,
          style: const TextStyle(fontSize: 13, color: Color(0xFF111827)),
          onChanged: (_) => controller.passwordError.value = '',
          decoration: InputDecoration(
            hintText: 'Enter your password',
            hintStyle: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 12),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(
                Icons.lock_outline_rounded,
                color: controller.passwordError.value.isNotEmpty
                    ? const Color(0xFFDC2626)
                    : controller.primaryColor,
                size: 17,
              ),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                controller.isPasswordVisible.value
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: const Color(0xFF9CA3AF),
                size: 17,
              ),
              onPressed: () => controller.isPasswordVisible.toggle(),
            ),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: controller.primaryColor.withValues(alpha: 0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: controller.passwordError.value.isNotEmpty
                    ? const Color(0xFFDC2626)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: controller.primaryColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFDC2626)),
            ),
          ),
        )),
        Obx(() => controller.passwordError.value.isNotEmpty
            ? Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFDC2626), size: 12),
              const SizedBox(width: 4),
              Text(
                controller.passwordError.value,
                style: const TextStyle(fontSize: 10.5, color: Color(0xFFDC2626)),
              ),
            ],
          ),
        )
            : const SizedBox.shrink()),
        const SizedBox(height: 16),
        Obx(() => SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: controller.isLoading.value ? null : controller.loginWithPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: controller.primaryColor,
              foregroundColor: Colors.white,
              disabledBackgroundColor: controller.primaryColor.withValues(alpha: 0.6),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: controller.isLoading.value
                ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : const Text('Login', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        )),
        if (controller.isLandlord) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.withValues(alpha: 0.15))),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'OR',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.withValues(alpha: 0.15))),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton(
              onPressed: controller.isLoading.value ? null : controller.goToSignup,
              style: OutlinedButton.styleFrom(
                foregroundColor: controller.primaryColor,
                side: BorderSide(color: controller.primaryColor.withValues(alpha: 0.2)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_add_rounded, size: 15),
                  SizedBox(width: 6),
                  Text('Create New Account', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Center(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'By continuing, you agree to our ',
              style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF)),
              children: [
                TextSpan(
                  text: 'Terms & Privacy Policy',
                  style: TextStyle(
                    fontSize: 10,
                    color: controller.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OtpSection extends GetView<LoginController> {
  const _OtpSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Verify OTP 🔐',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 1),
        Row(
          children: [
            Expanded(
              child: Text(
                'OTP sent to ${controller.contactController.text}',
                style: const TextStyle(fontSize: 11.5, color: Color(0xFF6B7280)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: controller.editContact,
              child: Text(
                'Edit',
                style: TextStyle(
                  fontSize: 11.5,
                  color: controller.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (i) => _OtpBox(index: i)),
        ),
        Obx(() => controller.otpError.value.isNotEmpty
            ? Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFDC2626), size: 12),
              const SizedBox(width: 4),
              Text(
                controller.otpError.value,
                style: const TextStyle(fontSize: 10.5, color: Color(0xFFDC2626)),
              ),
            ],
          ),
        )
            : const SizedBox.shrink()),
        const SizedBox(height: 16),
        Obx(() => SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: controller.isLoading.value ? null : controller.verifyOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: controller.primaryColor,
              foregroundColor: Colors.white,
              disabledBackgroundColor: controller.primaryColor.withValues(alpha: 0.6),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: controller.isLoading.value
                ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            )
                : const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Verify & Continue', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(width: 6),
                Icon(Icons.verified_rounded, size: 15),
              ],
            ),
          ),
        )),
        const SizedBox(height: 12),
        Center(
          child: Obx(() => controller.canResend.value
              ? GestureDetector(
            onTap: controller.resendOtp,
            child: controller.isResending.value
                ? SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: controller.primaryColor,
              ),
            )
                : RichText(
              text: TextSpan(
                text: "Didn't receive OTP? ",
                style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
                children: [
                  TextSpan(
                    text: 'Resend',
                    style: TextStyle(
                      fontSize: 11,
                      color: controller.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          )
              : RichText(
            text: TextSpan(
              text: 'Resend OTP in ',
              style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
              children: [
                TextSpan(
                  text: '${controller.timerSeconds.value}s',
                  style: TextStyle(
                    fontSize: 11,
                    color: controller.primaryColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          )),
        ),
        const SizedBox(height: 5),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline_rounded, size: 11, color: Color(0xFFB45309)),
                SizedBox(width: 4),
                Text(
                  'Demo OTP: 1234',
                  style: TextStyle(fontSize: 9.5, color: Color(0xFFB45309), fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OtpBox extends GetView<LoginController> {
  final int index;
  const _OtpBox({required this.index});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isFilled = controller.otpControllers[index].text.isNotEmpty;
      final hasError = controller.otpError.value.isNotEmpty;

      return SizedBox(
        width: 52,
        height: 52,
        child: TextFormField(
          controller: controller.otpControllers[index],
          focusNode: controller.otpFocusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: hasError ? const Color(0xFFDC2626) : controller.primaryColor,
          ),
          onChanged: (v) => controller.onOtpChanged(v, index),
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: isFilled
                ? controller.primaryColor.withValues(alpha: 0.07)
                : const Color(0xFFF9FAFB),
            contentPadding: EdgeInsets.zero,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: controller.primaryColor.withValues(alpha: 0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: hasError
                    ? const Color(0xFFDC2626)
                    : isFilled
                    ? controller.primaryColor
                    : const Color(0xFFE5E7EB),
                width: isFilled ? 1.5 : 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: hasError ? const Color(0xFFDC2626) : controller.primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
      );
    });
  }
}
