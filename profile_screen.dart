import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/user_model.dart';
import '../utils/app_theme.dart';
import '../widgets/app_widgets.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel user;
  final VoidCallback onLogout;
  final void Function(UserModel) onProfileUpdate;

  const ProfileScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.onProfileUpdate,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;

  late UserModel _profileData;

  late TextEditingController _namaController;
  late TextEditingController _kelasController;
  late TextEditingController _prodiController;
  late TextEditingController _angkatanController;

  @override
  void initState() {
    super.initState();
    _profileData = widget.user;

    _namaController = TextEditingController(text: _profileData.nama);
    _kelasController = TextEditingController(text: _profileData.kelas);
    _prodiController = TextEditingController(text: _profileData.prodi);
    _angkatanController = TextEditingController(text: _profileData.angkatan);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kelasController.dispose();
    _prodiController.dispose();
    _angkatanController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      _profileData = UserModel(
        nama: _namaController.text,
        nim: _profileData.nim,
        password: _profileData.password,
        kelas: _kelasController.text,
        prodi: _prodiController.text,
        angkatan: _angkatanController.text,
        foto: _profileData.foto,
      );

      _isEditing = false;
    });

    widget.onProfileUpdate(_profileData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text("Profil"),
        actions: [
          IconButton(
            onPressed: () => setState(() => _isEditing = !_isEditing),
            icon: Icon(_isEditing ? Icons.close : Icons.edit),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // AVATAR
            CircleAvatar(
              radius: 45,
              backgroundColor: AppColors.primary,
              child: Text(
                _profileData.nama.isNotEmpty
                    ? _profileData.nama[0].toUpperCase()
                    : "U",
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              _profileData.nama,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(_profileData.nim),

            const SizedBox(height: 20),

            _isEditing ? _buildForm() : _buildInfo(),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.onLogout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: const Text("Logout"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _item("Kelas", _profileData.kelas),
          _item("Prodi", _profileData.prodi),
          _item("Angkatan", _profileData.angkatan),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        AppTextField(
          label: "Nama",
          placeholder: "Masukkan nama",
          prefixIcon: Icons.person,
          controller: _namaController,
        ),
        AppTextField(
          label: "Kelas",
          placeholder: "Masukkan kelas",
          prefixIcon: Icons.class_,
          controller: _kelasController,
        ),
        AppTextField(
          label: "Prodi",
          placeholder: "Masukkan prodi",
          prefixIcon: Icons.school,
          controller: _prodiController,
        ),
        AppTextField(
          label: "Angkatan",
          placeholder: "Masukkan angkatan",
          prefixIcon: Icons.calendar_today,
          controller: _angkatanController,
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _saveProfile,
            child: const Text("Simpan"),
          ),
        )
      ],
    );
  }

  Widget _item(String title, String value) {
    return ListTile(
      title: Text(title),
      subtitle: Text(value),
    );
  }
}