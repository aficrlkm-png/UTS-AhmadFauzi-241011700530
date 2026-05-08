import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:uts_flutter_fauzi/page/dashboard.dart';
import 'package:uts_flutter_fauzi/page/profile_page.dart';

void main() {
  runApp(const UTSApp());
}

class UTSApp extends StatefulWidget { // Ubah ke Stateful untuk mengelola data profile global
  const UTSApp({super.key});

  @override
  State<UTSApp> createState() => _UTSAppState();
}

class _UTSAppState extends State<UTSApp> {
  Map<String, dynamic> _userData = {
    "name": "Fauzi Developer",
    "role": "Sistem Informasi Student",
    "status": "Active",
  };

  void _updateUserData(Map<String, dynamic> newData) {
    setState(() {
      _userData = newData;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // TEMA DISESUAIKAN DENGAN KONSEP MODERN DARK & NEON GREEN
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Deep Navy Background
        primaryColor: const Color(0xFF39FF14), // Neon Green
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF39FF14),
          surface: Color(0xFF1E293B), // Warna kartu/container
        ),
      ),
      home: MainScreen(userData: _userData, onUpdate: _updateUserData),
    );
  }
}

class MainScreen extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(Map<String, dynamic>) onUpdate;

  const MainScreen({super.key, required this.userData, required this.onUpdate});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // List halaman dengan data yang dikirim ke Dashboard & Profile
    final List<Widget> _pages = [
      DashboardPage(),
      ProfilePage(), 
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B), // Selaras dengan warna surface
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.mobile_friendly_sharp, color: Color(0xFF39FF14)), // Neon Green
                SizedBox(width: 8),
                Text("Mobile Programming", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white)),
              ],
            ),
            const Text("Nafiah Muslimah, S.Si., M.Kom", 
              style: TextStyle(fontSize: 11, color: Colors.grey, letterSpacing: 1.1)),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: const BoxDecoration(
          color: Color(0xFF1E293B), // Background Nav Bar Gelap
          border: Border(top: BorderSide(color: Colors.white10, width: 1)),
        ),
        child: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.dashboard_outlined),
              title: const Text("Dashboard"),
              selectedColor: const Color(0xFF39FF14), // Neon Green
              unselectedColor: Colors.grey,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.account_circle_outlined),
              title: const Text("Profile"),
              selectedColor: const Color(0xFF39FF14), // Neon Green
              unselectedColor: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}