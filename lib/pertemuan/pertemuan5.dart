import 'package:flutter/material.dart';
// Jika file pertemuan_page.dart berada di folder yang sama, gunakan:
// import 'pertemuan_page.dart';
// Jika berada di folder luar, gunakan ../ seperti kode awalmu:
import '../pertemuan_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  final List<Map<String, String>> meetings = const [
    {"title": "Pertemuan 1", "subtitle": "Pengenalan Android"},
    {"title": "Pertemuan 2", "subtitle": "Widget & Button"},
    {"title": "Pertemuan 3", "subtitle": "Activity & Intent"},
    {"title": "Pertemuan 4", "subtitle": "Toast & AlertDialog"},
    {"title": "Pertemuan 5", "subtitle": "List View"},
    {"title": "Pertemuan 6", "subtitle": "CheckBox"},
    {"title": "Pertemuan 7", "subtitle": "Radio Button"},
  ];

  @override
  Widget build(BuildContext context) {
    // TAMBAHKAN Scaffold agar tidak error "No Material widget found"
    return Scaffold(
      backgroundColor: const Color(0xFF1A1F26), // Background gelap sesuai tema
      appBar: AppBar(
        title: const Text("Daftar Pertemuan"),
        backgroundColor: const Color(0xFF252C36),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: meetings.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF252C36),
              borderRadius: BorderRadius.circular(15),
              border: const Border(
                left: BorderSide(color: Color(0xFF39FF14), width: 4),
              ),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF39FF14),
                child: Text("${index + 1}", 
                  style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
              title: Text(
                meetings[index]['title'] ?? "Pertemuan", 
                style: const TextStyle(color: Color(0xFF39FF14), fontWeight: FontWeight.bold)
              ),
              subtitle: Text(
                meetings[index]['subtitle'] ?? "Materi", 
                style: const TextStyle(color: Colors.white70)
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PertemuanPage(
                      title: meetings[index]['title']!,
                      subtitle: meetings[index]['subtitle']!,
                      // Jika PertemuanPage membutuhkan fileName (seperti di image_873f11.png), 
                      // tambahkan di sini:
                      // fileName: "pertemuan${index + 1}.pdf", 
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}