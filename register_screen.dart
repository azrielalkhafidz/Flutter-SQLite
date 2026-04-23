import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../database/database_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();

  final TextEditingController _nimController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _nimController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await DatabaseHelper.instance.registerUser({
        'nama': _fullNameController.text.trim(),
        'nim': _nimController.text.trim(),
        'password': _passwordController.text.trim(),
        'kelas': 'Teknik',
        'prodi': 'Informatika',
        'angkatan': 2022,
        'foto': '',
      });

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Register berhasil"),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text("Register"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: "Nama Lengkap",
                placeholder: "Masukkan nama lengkap",
                prefixIcon: Icons.person,
                controller: _fullNameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama wajib diisi";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                label: "NIM",
                placeholder: "Masukkan NIM",
                prefixIcon: Icons.badge,
                controller: _nimController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "NIM wajib diisi";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                label: "Password",
                placeholder: "Masukkan password",
                prefixIcon: Icons.lock,
                controller: _passwordController,
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password wajib diisi";
                  }
                  if (value.length < 6) {
                    return "Password minimal 6 karakter";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                label: "Konfirmasi Password",
                placeholder: "Ulangi password",
                prefixIcon: Icons.lock_outline,
                controller: _confirmPasswordController,
                obscureText: true,
                validator: (value) {
                  if (value != _passwordController.text) {
                    return "Password tidak cocok";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              AppPrimaryButton(
                label: "DAFTAR",
                onPressed: registerUser,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
