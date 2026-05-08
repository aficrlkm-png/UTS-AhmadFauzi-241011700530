import 'package:flutter/material.dart';

class WidgetButtonPage extends StatelessWidget {
  const WidgetButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        title: const Text("Pertemuan 2: Widget & Button", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor:  Color(0xFF1E293B),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            const Text(
              "Layout Widgets",
              style: TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFF39FF14) 
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Mempelajari susunan elemen secara Horizontal (Row) dan Vertikal (Column).",
              style: TextStyle(color: Colors.white.withOpacity(0.6)),
            ),
            const SizedBox(height: 30),

            // CARD UNTUK ROW
            _buildLayoutCard(
              title: "Widget Row (Horizontal)",
              description: "Menyusun widget ke samping secara mendatar.",
              icon: Icons.view_column_outlined,
              content: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatusChip("Item 1"),
                  _buildStatusChip("Item 2"),
                  _buildStatusChip("Item 3"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CARD UNTUK COLUMN
            _buildLayoutCard(
              title: "Widget Column (Vertical)",
              description: "Menyusun widget berurutan dari atas ke bawah.",
              icon: Icons.view_stream_outlined,
              content: Column(
                children: [
                  _buildListTile("Elemen Pertama"),
                  const SizedBox(height: 10),
                  _buildListTile("Elemen Kedua"),
                  const SizedBox(height: 10),
                  _buildListTile("Elemen Ketiga"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk membungkus contoh layout
  Widget _buildLayoutCard({
    required String title, 
    required String description, 
    required IconData icon, 
    required Widget content
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Dark surface
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF39FF14), size: 20),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(description, style: TextStyle(fontSize: 12, color: Colors.grey[400])),
          const SizedBox(height: 20),
          content,
        ],
      ),
    );
  }

  // Komponen kecil untuk Row
  Widget _buildStatusChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF39FF14).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.3)),
      ),
      child: Text(label, style: const TextStyle(color: Color(0xFF39FF14), fontSize: 12)),
    );
  }

  // Komponen kecil untuk Column
  Widget _buildListTile(String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}