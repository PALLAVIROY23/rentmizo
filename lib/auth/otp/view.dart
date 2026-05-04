import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../login/controller.dart';

class OtpView extends GetView<LoginController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FD),
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          // ── Curved Header ───────────────────────────────────────────────────
          _buildHeader(),

          // ── Scrollable body ─────────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildTopInfo(),
                  const SizedBox(height: 36),
                  _buildOtpBoxes(),
                  const SizedBox(height: 12),
                  _buildErrorText(),
                  const SizedBox(height: 36),
                  _buildVerifyButton(),
                  const SizedBox(height: 24),
                  _buildResendRow(),
                  const SizedBox(height: 20),
                  _buildDemoHint(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Header
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    // Removed Obx since primaryColor and gradientEnd are effectively static for the session
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [controller.primaryColor, controller.gradientEnd],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: controller.primaryColor.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Back button row
          Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3), width: 1),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Shield icon with pulse ring
          Stack(
            alignment: Alignment.center,
            children: [
              // Outer pulse ring
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
              // Inner icon container
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withValues(alpha: 0.4), width: 1.5),
                ),
                child: const Icon(Icons.shield_rounded,
                    color: Colors.white, size: 34),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            'OTP Verification',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Secure login with one-time password',
            style: TextStyle(
              fontSize: 12.5,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Top info — sent-to + edit
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildTopInfo() {
    // Removed Obx since contact details don't change while on this page
    return Column(
      children: [
        Text(
          'We sent a 4-digit code to',
          style: TextStyle(
              fontSize: 13, color: Colors.grey.shade500, height: 1.5),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              controller.contactController.text.contains('@')
                  ? Icons.email_rounded
                  : Icons.phone_android_rounded,
              size: 15,
              color: controller.primaryColor,
            ),
            const SizedBox(width: 6),
            Text(
              controller.contactController.text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                controller.editContact();
                Get.back();
              },
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: controller.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Edit',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: controller.primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  4 OTP Boxes
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildOtpBoxes() {
    return Obx(() {
      // Accessing reactive variables to ensure Obx tracks them
      final hasError = controller.otpError.value.isNotEmpty;
      // Accessing filledOtp.value triggers rebuild when typing
      final _ = controller.filledOtp.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(4, (i) {
          final isFilled = controller.otpControllers[i].text.isNotEmpty;

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: 60,
            height: 64,
            child: TextFormField(
              controller: controller.otpControllers[i],
              focusNode: controller.otpFocusNodes[i],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: hasError
                    ? const Color(0xFFDC2626)
                    : isFilled
                    ? controller.primaryColor
                    : const Color(0xFF111827),
              ),
              onChanged: (v) => controller.onOtpChanged(v, i),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: hasError
                    ? const Color(0xFFFEE2E2)
                    : isFilled
                    ? controller.primaryColor.withValues(alpha: 0.07)
                    : Colors.white,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: hasError
                        ? const Color(0xFFDC2626)
                        : isFilled
                        ? controller.primaryColor
                        : const Color(0xFFE5E7EB),
                    width: isFilled ? 2 : 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: hasError
                        ? const Color(0xFFDC2626)
                        : controller.primaryColor,
                    width: 2.5,
                  ),
                ),
              ),
            ),
          );
        }),
      );
    });
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Error text
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildErrorText() {
    return Obx(() => AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: controller.otpError.value.isNotEmpty
          ? Container(
        key: const ValueKey('err'),
        margin: const EdgeInsets.only(top: 8),
        padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded,
                color: Color(0xFFDC2626), size: 15),
            const SizedBox(width: 6),
            Text(
              controller.otpError.value,
              style: const TextStyle(
                  fontSize: 12, color: Color(0xFFDC2626)),
            ),
          ],
        ),
      )
          : const SizedBox.shrink(key: ValueKey('no-err')),
    ));
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Verify Button
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildVerifyButton() {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: controller.isLoading.value ? null : controller.verifyOtp,
        style: ElevatedButton.styleFrom(
          backgroundColor: controller.primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor:
          controller.primaryColor.withValues(alpha: 0.5),
          elevation: 0,
          shadowColor: controller.primaryColor.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        child: controller.isLoading.value
            ? const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
              color: Colors.white, strokeWidth: 2.5),
        )
            : const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified_rounded, size: 20),
            SizedBox(width: 10),
            Text('Verify & Continue',
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    ));
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Resend Row
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildResendRow() {
    return Obx(() => controller.canResend.value
        ? GestureDetector(
      onTap: controller.resendOtp,
      child: controller.isResending.value
          ? SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
            strokeWidth: 2, color: controller.primaryColor),
      )
          : RichText(
        text: TextSpan(
          text: "Didn't receive the code? ",
          style: const TextStyle(
              fontSize: 13, color: Color(0xFF9CA3AF)),
          children: [
            TextSpan(
              text: 'Resend OTP',
              style: TextStyle(
                fontSize: 13,
                color: controller.primaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    )
        : Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.timer_outlined,
            size: 15, color: Colors.grey.shade400),
        const SizedBox(width: 6),
        RichText(
          text: TextSpan(
            text: 'Resend OTP in ',
            style:
            const TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
            children: [
              TextSpan(
                text: '${controller.timerSeconds.value}s',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: controller.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    ));
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Demo hint
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildDemoHint() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDE68A), width: 1),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lightbulb_outline_rounded,
              size: 15, color: Color(0xFFB45309)),
          SizedBox(width: 7),
          Text(
            'Demo: Use OTP ',
            style: TextStyle(fontSize: 12, color: Color(0xFFB45309)),
          ),
          Text(
            '1 2 3 4',
            style: TextStyle(
                fontSize: 12,
                color: Color(0xFFB45309),
                fontWeight: FontWeight.w800,
                letterSpacing: 3),
          ),
        ],
      ),
    );
  }
}
