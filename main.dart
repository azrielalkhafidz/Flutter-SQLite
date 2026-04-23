// Nama Program : Aplikasi Login & Dashboard
// Author       : Azriel Al Khafidz
// Versi        : 1.0.0
// Ownership    : Pribadi
// Deskripsi    : Membuat halaman Login dan Dashboard


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'models/user_model.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/calendar_screen.dart' hide UserModel;
import 'screens/schedule_screen.dart';
import 'screens/news_screen.dart';
import 'utils/app_theme.dart';
import 'database/database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 KHUSUS DESKTOP
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  await DatabaseHelper.instance.database;
  final db = await DatabaseHelper.instance.database;

  final tables =
      await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");

  print("DAFTAR TABEL:");
  print(tables);
  runApp(const ScholarlyApp());
}

class ScholarlyApp extends StatelessWidget {
  const ScholarlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scholarly Gallery',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const AppRouter(),
    );
  }
}

// ─── App Router — checks session then routes accordingly ──────────────────────
class AppRouter extends StatefulWidget {
  const AppRouter({super.key});

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter> {
  bool _isLoading = true;
  UserModel? _currentUser;
  String? _sessionToken;

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final session = await AuthService.getSession();
    if (session != null) {
      setState(() {
        _sessionToken = session['token'];
        _currentUser = session['user'];
      });
    }
    setState(() => _isLoading = false);
  }

  void _handleLogin(String token, UserModel user) async {
    await AuthService.saveSession(token, user);

    print("LOGIN USER: ${user.nama}");
    print("LOGIN NIM: ${user.nim}");

    setState(() {
      _sessionToken = token;
      _currentUser = user;
    });
  }

  Future<void> _handleLogout() async {
    await AuthService.clearSession();

    setState(() {
      _currentUser = null;
      _sessionToken = null;
    });
  }

  void _handleProfileUpdate(UserModel updatedUser) {
    setState(() => _currentUser = updatedUser);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (_sessionToken == null || _currentUser == null) {
      return LoginScreen(
        onLogin: _handleLogin,
        onNavigateToRegister: () => _push(context, const RegisterScreen()),
        onNavigateToForgot: () => _push(context, const ForgotPasswordScreen()),
      );
    }

    return MainShell(
      currentUser: _currentUser!,
      onLogout: _handleLogout,
      onProfileUpdate: _handleProfileUpdate,
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => screen,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}

// ─── Main Shell with Bottom Navigation ───────────────────────────────────────
class MainShell extends StatefulWidget {
  final UserModel currentUser;
  final VoidCallback onLogout;
  final void Function(UserModel) onProfileUpdate;

  const MainShell({
    super.key,
    required this.currentUser,
    required this.onLogout,
    required this.onProfileUpdate,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _buildScreens();
  }

  void _buildScreens() {
    _screens = [
      DashboardScreen(
        user: widget.currentUser,
        onNavigateToCalendar: () =>
            _navigateTo(context, const CalendarScreen()),
      ),
      const ScheduleScreen(),
      const NewsScreen(),
      ProfileScreen(
        user: widget.currentUser,
        onLogout: widget.onLogout,
        onProfileUpdate: widget.onProfileUpdate,
      ),
    ];
  }

  @override
  void didUpdateWidget(MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentUser != widget.currentUser) {
      _buildScreens();
    }
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildSideDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, Icons.home_rounded, 'Home'),
              _navItem(1, Icons.calendar_month_rounded, 'Jadwal'),
              _navItem(2, Icons.newspaper_rounded, 'Berita'),
              _navItem(3, Icons.account_circle_rounded, 'Profil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isActive ? AppColors.primary : AppColors.outline,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: isActive ? AppColors.primary : AppColors.outline,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSideDrawer() {
    final navItems = [
      {'id': 0, 'label': 'Dashboard', 'icon': Icons.dashboard_rounded},
      {'id': 1, 'label': 'Jadwal Kuliah', 'icon': Icons.calendar_month_rounded},
      {'id': 2, 'label': 'Berita Kampus', 'icon': Icons.newspaper_rounded},
      {'id': 3, 'label': 'Profil', 'icon': Icons.account_circle_rounded},
    ];

    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.school_rounded,
                        color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Scholarly',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        widget.currentUser.nama,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Menu items
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                itemCount: navItems.length,
                itemBuilder: (context, index) {
                  final item = navItems[index];
                  final isActive = _selectedIndex == item['id'];
                  return ListTile(
                    leading: Icon(
                      item['icon'] as IconData,
                      color: isActive
                          ? AppColors.primary
                          : AppColors.onSurfaceVariant,
                    ),
                    title: Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color:
                            isActive ? AppColors.primary : AppColors.onSurface,
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    tileColor:
                        isActive ? AppColors.primary.withOpacity(0.08) : null,
                    onTap: () {
                      setState(() => _selectedIndex = item['id'] as int);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            // Logout
            Padding(
              padding: const EdgeInsets.all(16),
              child: ListTile(
                leading: const Icon(Icons.logout_rounded, color: Colors.red),
                title: const Text(
                  'Logout',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Colors.red,
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFFFFE4E4)),
                ),
                tileColor: const Color(0xFFFFF5F5),
                onTap: () {
                  Navigator.pop(context);
                  widget.onLogout();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
