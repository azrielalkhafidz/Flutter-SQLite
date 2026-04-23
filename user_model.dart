class UserModel {
  final String nama;
  final String nim;
  final String password;
  final String kelas;
  final String prodi;
  final String angkatan;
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
      angkatan: map['angkatan'].toString(),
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

  UserModel copyWith({
    String? nama,
    String? nim,
    String? password,
    String? kelas,
    String? prodi,
    String? angkatan,
    String? foto,
  }) {
    return UserModel(
      nama: nama ?? this.nama,
      nim: nim ?? this.nim,
      password: password ?? this.password,
      kelas: kelas ?? this.kelas,
      prodi: prodi ?? this.prodi,
      angkatan: angkatan ?? this.angkatan,
      foto: foto ?? this.foto,
    );
  }
}

class ScheduleItem {
  final int id;
  final String no;
  final String day;
  final String startTime;
  final String endTime;
  final String course;
  final String lecturer;
  final String room;

  const ScheduleItem({
    required this.id,
    required this.no,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.course,
    required this.lecturer,
    required this.room,
  });
}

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