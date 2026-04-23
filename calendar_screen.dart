import 'package:flutter/material.dart';

class UserModel {
  final String nama;
  final String nim;
  final String password;
  final String kelas;
  final String prodi;
  final int angkatan;
  final String? foto;

  UserModel({
    required this.nama,
    required this.nim,
    required this.password,
    required this.kelas,
    required this.prodi,
    required this.angkatan,
    this.foto,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      nama: map['nama'] ?? '',
      nim: map['nim'] ?? '',
      password: map['password'] ?? '',
      kelas: map['kelas'] ?? '',
      prodi: map['prodi'] ?? '',
      angkatan: map['angkatan'] ?? 0,
      foto: map['foto'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'nim': nim,
      'password': password,
      'kelas': kelas,
      'prodi': prodi,
      'angkatan': angkatan,
      'foto': foto,
    };
  }
}

// tetap dipakai Calendar
class CalendarEvent {
  final String date;
  final String title;
  final String type;

  const CalendarEvent({
    required this.date,
    required this.title,
    required this.type,
  });
}

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
      ),
      body: const Center(
        child: Text('Calendar Screen'),
      ),
    );
  }
}
