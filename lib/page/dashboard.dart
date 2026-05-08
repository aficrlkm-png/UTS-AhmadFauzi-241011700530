import 'package:flutter/material.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan1.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan2.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan3.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan4.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan5.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan6.dart';
import 'package:uts_flutter_fauzi/pertemuan/pertemuan7.dart';

class DashboardPage extends StatelessWidget {
  final Map<String, dynamic>? userData;
  final Function(Map<String, dynamic>)? onUpdate;

  const DashboardPage({super.key, this.userData, this.onUpdate});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        "title": "Pertemuan 1",
        "subtitle": "Pengenalan Android",
        "icon": Icons.android,
        "page": const IntroAndroidPage(),
      },
      {
        "title": "Pertemuan 2",
        "subtitle": "Widget & Button",
        "icon": Icons.smart_button,
        "page": const WidgetButtonPage(),
      },
      {
        "title": "Pertemuan 3",
        "subtitle": "Activity & Intent",
        "icon": Icons.move_up,
        "page": const IntentPage(),
      },
      {
        "title": "Pertemuan 4",
        "subtitle": "Toast & AlertDialog",
        "icon": Icons.notification_important,
        "page": const ToastDialogPage(),
      },
      {
        "title": "Pertemuan 5",
        "subtitle": "List & GridView",
        "icon": Icons.view_list_rounded,
        "page": const ListPage(),
      },
      {
        "title": "Pertemuan 6",
        "subtitle": "Checkbox",
        "icon": Icons.check_box_outlined,
        "page": const CheckboxPage(),
      },
      {
        "title": "Pertemuan 7",
        "subtitle": "Radio Button",
        "icon": Icons.radio_button_checked,
        "page": const RadiobuttonPage(),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), 
      body: CustomScrollView(
        slivers: [
          // Header Modern dengan Sapaan
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back,",
                    style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
                  ),
                  Text(
                    userData?['name'] ?? "Ahmad Fauzi",
                    style: const TextStyle(
                      color: Color(0xFF39FF14),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Learning Modules",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),

          // Grid Menu Items
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = menuItems[index];
                  return _buildMenuCard(
                    context,
                    title: item['title'],
                    subtitle: item['subtitle'],
                    icon: item['icon'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => item['page']),
                      );
                    },
                  );
                },
                childCount: menuItems.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Card Surface
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF39FF14).withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon dengan aksen Neon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF39FF14).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 32, color: const Color(0xFF39FF14)),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 15, 
                    color: Colors.white
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.5)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}