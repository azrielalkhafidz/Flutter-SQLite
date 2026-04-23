import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/user_model.dart' show UserModel, ScheduleItem;
import '../utils/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  final UserModel user;
  final VoidCallback onNavigateToCalendar;

  const DashboardScreen({
    super.key,
    required this.user,
    required this.onNavigateToCalendar,
  });

  static const _scheduleData = [
    ScheduleItem(
      id: 1,
      no: '01',
      day: 'Senin',
      startTime: '08:00',
      endTime: '10:30',
      course: 'Algoritma',
      lecturer: 'Ahmad Rizki',
      room: 'Lab A',
    ),
    ScheduleItem(
      id: 2,
      no: '02',
      day: 'Senin',
      startTime: '13:00',
      endTime: '15:30',
      course: 'Human Computer Interaction',
      lecturer: 'Intan Sari',
      room: 'R203',
    ),
    ScheduleItem(
      id: 3,
      no: '03',
      day: 'Selasa',
      startTime: '09:00',
      endTime: '11:00',
      course: 'Database',
      lecturer: 'Dimas Putra',
      room: 'R101',
    ),
  ];

  Map<String, String> _getStatus(String day, String start, String end) {
    const currentDay = 'Selasa';
    const currentTime = '09:45';

    if (day != currentDay) return {'label': 'Belum Mulai', 'color': 'grey'};
    if (currentTime.compareTo(start) < 0) {
      return {'label': 'Belum Mulai', 'color': 'red'};
    }
    if (currentTime.compareTo(start) >= 0 &&
        currentTime.compareTo(end) <= 0) {
      return {'label': 'Sedang Berlangsung', 'color': 'green'};
    }
    return {'label': 'Selesai', 'color': 'grey'};
  }

  Color _statusColor(String color) {
    switch (color) {
      case 'green':
        return AppColors.success;
      case 'red':
        return AppColors.error;
      default:
        return AppColors.outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: Builder(
          builder: (ctx) => IconButton(
            onPressed: () => Scaffold.of(ctx).openDrawer(),
            icon: const Icon(Icons.menu_rounded, color: AppColors.primary),
          ),
        ),
        title: Text(
          'Scholarly Gallery',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            color: AppColors.onBackground,
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryFixed,
              child: Text(
                user.nama.isNotEmpty ? user.nama[0].toUpperCase() : 'S',
                style: GoogleFonts.plusJakartaSans(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(),
            const SizedBox(height: 28),
            _buildScheduleCard(context),
            const SizedBox(height: 20),
            _buildAnnouncementCard(),
            const SizedBox(height: 16),
            _buildCampusInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppColors.primaryFixed,
          child: Text(
            user.nama.isNotEmpty ? user.nama[0].toUpperCase() : 'S',
            style: GoogleFonts.plusJakartaSans(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 26,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, ${user.nama}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.onSurface,
                ),
              ),
              Text(
                '${user.prodi} - ${user.kelas}',
                style: GoogleFonts.inter(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Jadwal Perkuliahan',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: onNavigateToCalendar,
                  child: const Text('Kalender'),
                ),
              ],
            ),
          ),
          ..._scheduleData.map((item) {
            final status =
                _getStatus(item.day, item.startTime, item.endTime);
            return ListTile(
              title: Text(item.course),
              subtitle: Text('${item.day} ${item.startTime}-${item.endTime}'),
              trailing: Text(
                status['label']!,
                style: TextStyle(
                  color: _statusColor(status['color']!),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Pengisian KRS sampai 30 April!',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _buildCampusInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text('Info kampus terbaru'),
    );
  }
}