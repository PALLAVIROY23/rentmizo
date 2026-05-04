import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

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
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              child: Column(
                children: [
                  _buildFormCard(),
                  const SizedBox(height: 20),
                  _buildLoginRow(),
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 54, 24, 28),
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
            color: controller.primaryColor.withOpacity(0.32),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: Colors.white.withOpacity(0.3), width: 1),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  controller.isLandlord
                      ? 'Register as Landlord / Owner'
                      : 'Register as Tenant / Resident',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.82),
                  ),
                ),
              ],
            ),
          ),
          // Role badge icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: Colors.white.withOpacity(0.3), width: 1.5),
            ),
            child: Icon(
              controller.isLandlord
                  ? Icons.business_rounded
                  : Icons.person_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Form Card
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildFormCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: controller.primaryColor.withOpacity(0.09),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Section title ─────────────────────────────────────────────
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: controller.lightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.person_add_rounded,
                    color: controller.primaryColor, size: 20),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personal Details',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  Text(
                    'Fill in your information below',
                    style: TextStyle(
                        fontSize: 11.5, color: Color(0xFF9CA3AF)),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 22),
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          const SizedBox(height: 22),

          // ── Full Name ─────────────────────────────────────────────────
          _buildLabel('Full Name', Icons.badge_rounded),
          const SizedBox(height: 8),
          _buildInputField(
            textController: controller.nameController,
            focusNode: controller.nameFocus,
            nextFocus: controller.mobileFocus,
            hint: 'e.g. Rahul Sharma',
            prefixIcon: Icons.person_outline_rounded,
            error: controller.nameError,
            inputType: TextInputType.name,
            capitalization: TextCapitalization.words,
          ),
          _buildErrorWidget(controller.nameError),

          const SizedBox(height: 18),

          // ── Mobile ────────────────────────────────────────────────────
          _buildLabel('Mobile Number', Icons.phone_android_rounded),
          const SizedBox(height: 8),
          _buildInputField(
            textController: controller.mobileController,
            focusNode: controller.mobileFocus,
            nextFocus: controller.emailFocus,
            hint: '10-digit mobile number',
            prefixIcon: Icons.phone_android_rounded,
            error: controller.mobileError,
            inputType: TextInputType.phone,
            maxLength: 10,
            prefix: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 14),
              decoration: const BoxDecoration(
                border: Border(
                    right: BorderSide(
                        color: Color(0xFFE5E7EB), width: 1)),
              ),
              child: Text(
                '+91',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: controller.primaryColor,
                ),
              ),
            ),
          ),
          _buildErrorWidget(controller.mobileError),

          const SizedBox(height: 18),

          // ── Email ─────────────────────────────────────────────────────
          _buildLabel('Email Address', Icons.email_rounded),
          const SizedBox(height: 8),
          _buildInputField(
            textController: controller.emailController,
            focusNode: controller.emailFocus,
            nextFocus: controller.passwordFocus,
            hint: 'e.g. rahul@email.com',
            prefixIcon: Icons.email_outlined,
            error: controller.emailError,
            inputType: TextInputType.emailAddress,
          ),
          _buildErrorWidget(controller.emailError),

          const SizedBox(height: 18),

          // ── Password ──────────────────────────────────────────────────
          _buildLabel('Password', Icons.lock_rounded),
          const SizedBox(height: 8),
          _buildPasswordField(),
          _buildErrorWidget(controller.passwordError),

          // ── Strength bar ──────────────────────────────────────────────
          Obx(() => controller.password.value.isNotEmpty
              ? Padding(
            padding: const EdgeInsets.only(top: 10),
            child: _buildStrengthBar(),
          )
              : const SizedBox.shrink()),

          const SizedBox(height: 22),

          // ── Terms ─────────────────────────────────────────────────────
          _buildTermsRow(),
          _buildErrorWidget(controller.termsError),

          const SizedBox(height: 24),

          // ── Sign Up Button ────────────────────────────────────────────
          _buildSignupButton(),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Helpers
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildLabel(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 14, color: controller.primaryColor),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController textController,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required String hint,
    required IconData prefixIcon,
    required RxString error,
    TextInputType inputType = TextInputType.text,
    TextCapitalization capitalization = TextCapitalization.none,
    int? maxLength,
    Widget? prefix,
  }) {
    return Obx(() => TextFormField(
      controller: textController,
      focusNode: focusNode,
      keyboardType: inputType,
      textCapitalization: capitalization,
      textInputAction:
      nextFocus != null ? TextInputAction.next : TextInputAction.done,
      maxLength: maxLength,
      inputFormatters: inputType == TextInputType.phone
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      onFieldSubmitted: (_) {
        if (nextFocus != null) nextFocus.requestFocus();
      },
      onChanged: (_) => error.value = '',
      style:
      const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
      decoration: InputDecoration(
        hintText: hint,
        counterText: '',
        hintStyle:
        const TextStyle(color: Color(0xFFD1D5DB), fontSize: 13),
        prefix: prefix,
        prefixIcon: prefix == null
            ? Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(prefixIcon,
              color: error.value.isNotEmpty
                  ? const Color(0xFFDC2626)
                  : controller.primaryColor,
              size: 20),
        )
            : null,
        filled: true,
        fillColor: error.value.isNotEmpty
            ? const Color(0xFFFEF2F2)
            : const Color(0xFFF9FAFB),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: error.value.isNotEmpty
                ? const Color(0xFFDC2626)
                : const Color(0xFFE5E7EB),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: error.value.isNotEmpty
                ? const Color(0xFFDC2626)
                : controller.primaryColor,
            width: 1.8,
          ),
        ),
      ),
    ));
  }

  Widget _buildPasswordField() {
    return Obx(() => TextFormField(
      controller: controller.passwordController,
      focusNode: controller.passwordFocus,
      obscureText: !controller.isPasswordVisible.value,
      textInputAction: TextInputAction.done,
      onChanged: controller.checkPasswordStrength,
      style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
      decoration: InputDecoration(
        hintText: 'Min. 6 characters',
        hintStyle:
        const TextStyle(color: Color(0xFFD1D5DB), fontSize: 13),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(Icons.lock_outline_rounded,
              color: controller.passwordError.value.isNotEmpty
                  ? const Color(0xFFDC2626)
                  : controller.primaryColor,
              size: 20),
        ),
        suffixIcon: GestureDetector(
          onTap: controller.togglePassword,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(
              controller.isPasswordVisible.value
                  ? Icons.visibility_off_rounded
                  : Icons.visibility_rounded,
              color: const Color(0xFF9CA3AF),
              size: 20,
            ),
          ),
        ),
        filled: true,
        fillColor: controller.passwordError.value.isNotEmpty
            ? const Color(0xFFFEF2F2)
            : const Color(0xFFF9FAFB),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: controller.passwordError.value.isNotEmpty
                ? const Color(0xFFDC2626)
                : const Color(0xFFE5E7EB),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: controller.passwordError.value.isNotEmpty
                ? const Color(0xFFDC2626)
                : controller.primaryColor,
            width: 1.8,
          ),
        ),
      ),
    ));
  }

  Widget _buildStrengthBar() {
    return Obx(() {
      final strength = controller.passwordStrength.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(4, (i) {
              final filled = i < strength;
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: i < 3 ? 5 : 0),
                  height: 5,
                  decoration: BoxDecoration(
                    color: filled
                        ? controller.strengthColor
                        : const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
          if (strength > 0) ...[
            const SizedBox(height: 5),
            Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: controller.strengthColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  'Password strength: ${controller.strengthLabel}',
                  style: TextStyle(
                    fontSize: 11,
                    color: controller.strengthColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ],
      );
    });
  }

  Widget _buildErrorWidget(RxString error) {
    return Obx(() => AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: error.value.isNotEmpty
          ? Padding(
        key: ValueKey(error.value),
        padding: const EdgeInsets.only(top: 6, left: 2),
        child: Row(
          children: [
            const Icon(Icons.error_outline_rounded,
                color: Color(0xFFDC2626), size: 13),
            const SizedBox(width: 5),
            Text(error.value,
                style: const TextStyle(
                    fontSize: 11.5, color: Color(0xFFDC2626))),
          ],
        ),
      )
          : const SizedBox.shrink(key: ValueKey('empty')),
    ));
  }

  Widget _buildTermsRow() {
    return Obx(() => GestureDetector(
      onTap: () => controller.toggleTerms(!controller.agreeToTerms.value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: controller.agreeToTerms.value
                  ? controller.primaryColor
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: controller.termsError.value.isNotEmpty
                    ? const Color(0xFFDC2626)
                    : controller.agreeToTerms.value
                    ? controller.primaryColor
                    : const Color(0xFFD1D5DB),
                width: 1.5,
              ),
            ),
            child: controller.agreeToTerms.value
                ? const Icon(Icons.check_rounded,
                color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: 'I agree to the ',
                style: const TextStyle(
                    fontSize: 12.5, color: Color(0xFF6B7280), height: 1.5),
                children: [
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      color: controller.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: controller.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildSignupButton() {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed:
        controller.isLoading.value ? null : controller.onSignUp,
        style: ElevatedButton.styleFrom(
          backgroundColor: controller.primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor:
          controller.primaryColor.withOpacity(0.5),
          elevation: 0,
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
            Icon(Icons.person_add_rounded, size: 20),
            SizedBox(width: 10),
            Text('Create Account',
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    ));
  }

  // ────────────────────────────────────────────────────────────────────────────
  //  Login Row
  // ────────────────────────────────────────────────────────────────────────────
  Widget _buildLoginRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account? ',
            style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
        GestureDetector(
          onTap: controller.goToLogin,
          child: Text(
            'Sign In',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: controller.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
