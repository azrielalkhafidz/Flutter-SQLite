import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../widgets/app_widgets.dart';

enum ForgotStep { inputEmail, inputOtp, resetPassword, success }

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  ForgotStep _step = ForgotStep.inputEmail;
  bool _isLoading = false;

  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSendOTP() async {
    if (_emailController.text.trim().isEmpty) {
      showAppSnackbar(context, 'Silakan masukkan email atau Student ID',
          isError: true);
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _step = ForgotStep.inputOtp;
    });
    showAppSnackbar(context, 'Kode OTP telah dikirim ke email Anda');
  }

  Future<void> _handleVerifyOTP() async {
    if (_otpController.text.trim().isEmpty) {
      showAppSnackbar(context, 'Masukkan kode verifikasi', isError: true);
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _step = ForgotStep.resetPassword;
    });
  }

  Future<void> _handleResetPassword() async {
    if (_newPasswordController.text.isEmpty) {
      showAppSnackbar(context, 'Masukkan password baru', isError: true);
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _step = ForgotStep.success;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  if (_step != ForgotStep.success)
                    IconButton(
                      onPressed: () {
                        if (_step == ForgotStep.inputEmail) {
                          Navigator.pop(context);
                        } else {
                          setState(() {
                            _step = ForgotStep.values[_step.index - 1];
                          });
                        }
                      },
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: AppColors.primary),
                    ),
                  Text(
                    'Reset Password',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onBackground,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.15, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: _buildStepContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_step) {
      case ForgotStep.inputEmail:
        return _buildEmailStep();
      case ForgotStep.inputOtp:
        return _buildOtpStep();
      case ForgotStep.resetPassword:
        return _buildResetStep();
      case ForgotStep.success:
        return _buildSuccessStep();
    }
  }

  Widget _buildEmailStep() {
    return _buildCard(
      key: const ValueKey('email'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lupa Password?',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Masukkan email atau Student ID Anda untuk menerima kode verifikasi.',
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          AppTextField(
            label: 'EMAIL / STUDENT ID',
            placeholder: 'name@university.ac.id',
            prefixIcon: Icons.mail_outline_rounded,
            controller: _emailController,
            enabled: !_isLoading,
          ),
          const SizedBox(height: 24),
          AppPrimaryButton(
            label: 'KIRIM KODE OTP',
            onPressed: _handleSendOTP,
            isLoading: _isLoading,
          ),
        ],
      ),
    );
  }

  Widget _buildOtpStep() {
    return _buildCard(
      key: const ValueKey('otp'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Verifikasi Kode',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Masukkan 6 digit kode yang kami kirimkan ke email Anda.',
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: 12,
              color: AppColors.primary,
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: '000000',
              hintStyle: TextStyle(
                color: AppColors.outline.withOpacity(0.4),
                fontSize: 28,
                letterSpacing: 12,
              ),
              filled: true,
              fillColor: AppColors.surfaceContainerHigh,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          AppPrimaryButton(
            label: 'VERIFIKASI KODE',
            onPressed: _handleVerifyOTP,
            isLoading: _isLoading,
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Kirim ulang kode?',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResetStep() {
    return _buildCard(
      key: const ValueKey('reset'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password Baru',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Buat password baru yang aman untuk akun Anda.',
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          AppTextField(
            label: 'PASSWORD BARU',
            placeholder: 'Masukkan password baru',
            prefixIcon: Icons.lock_outline_rounded,
            controller: _newPasswordController,
            obscureText: true,
            enabled: !_isLoading,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'KONFIRMASI PASSWORD',
            placeholder: 'Konfirmasi password baru',
            prefixIcon: Icons.lock_outline_rounded,
            controller: _confirmPasswordController,
            obscureText: true,
            enabled: !_isLoading,
          ),
          const SizedBox(height: 24),
          AppPrimaryButton(
            label: 'RESET PASSWORD',
            onPressed: _handleResetPassword,
            isLoading: _isLoading,
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessStep() {
    return _buildCard(
      key: const ValueKey('success'),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.success,
              size: 50,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Berhasil!',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Password Anda telah berhasil diperbarui. Silakan login kembali dengan password baru.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),
          AppPrimaryButton(
            label: 'KEMBALI KE LOGIN',
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required Widget child, required Key key}) {
    return SingleChildScrollView(
      key: key,
      padding: const EdgeInsets.all(24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 40,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
