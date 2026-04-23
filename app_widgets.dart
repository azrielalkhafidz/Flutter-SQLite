import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

/// ==============================
/// TEXT FIELD
/// ==============================
class AppTextField extends StatelessWidget {
  final String label;
  final String? placeholder;
  final IconData? prefixIcon;
  final Widget? suffixWidget; // 🔥 FIX TAMBAHAN INI
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool enabled;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.placeholder,
    this.prefixIcon,
    this.suffixWidget, // 🔥 FIX
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      enabled: enabled,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: placeholder,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixWidget, // 🔥 FIX INI JUGA
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

/// ==============================
/// PRIMARY BUTTON
/// ==============================
class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(label),
      ),
    );
  }
}

/// ==============================
/// SNACKBAR (FIXED)
/// ==============================
void showAppSnackbar(
  BuildContext context,
  String message, {
  bool isError = false, // 🔥 FIX NAMED PARAMETER
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: isError ? Colors.red : Colors.green, // optional nice UI
    ),
  );
}
