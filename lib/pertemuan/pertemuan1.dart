import 'package:flutter/material.dart';

class IntroAndroidPage extends StatelessWidget {
  const IntroAndroidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Latar belakang gelap (Deep Navy)
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        title: const Text(
          "1. Pertemuan 1 : Intro Android",
          style: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 251, 251, 251)),
        ),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Icon dengan Glow Effect
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF39FF14).withOpacity(0.1),
                ),
                child: const Icon(Icons.android_rounded, size: 80, color: Color(0xFF39FF14)),
              ),
            ),
            const SizedBox(height: 30),

            // Card Penjelasan Utama (Futuristic Style)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Apa itu Android?",
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.bold, 
                      color: Color(0xFF39FF14),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Android adalah sistem operasi berbasis Linux yang dirancang khusus untuk perangkat bergerak layar sentuh seperti smartphone dan tablet. Awalnya dikembangkan oleh Android Inc. dan kemudian diakuisisi oleh Google pada tahun 2005.",
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 15, height: 1.6, color: Colors.white70),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),

            // Section Keunggulan
            const Text(
              "Keunggulan Android",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 15),
            
            _buildFeatureItem(
              icon: Icons.code_rounded,
              title: "Open Source",
              description: "Memungkinkan pengembang untuk memodifikasi dan mendistribusikannya dengan bebas.",
            ),
            _buildFeatureItem(
              icon: Icons.hub_rounded,
              title: "Ekosistem Luas",
              description: "Didukung oleh komunitas developer terbesar dan jutaan aplikasi di Play Store.",
            ),
            _buildFeatureItem(
              icon: Icons.devices_other_rounded,
              title: "Multi-Platform",
              description: "Tersedia di berbagai device: Phone, Watch, TV, hingga Automotive.",
            ),

            const SizedBox(height: 30),

            // Tips Belajar (Neon Box)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF39FF14).withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.3), style: BorderStyle.solid),
              ),
              child: Row(
                children: [
                  const Icon(Icons.tips_and_updates_rounded, color: Colors.amber),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Tips: Pahami fundamental Widget & Lifecycle untuk membangun aplikasi yang efisien.",
                      style: TextStyle(
                        fontStyle: FontStyle.italic, 
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String title, required String description}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white10),
            ),
            child: Icon(icon, color: const Color(0xFF39FF14), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  description, 
                  style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}