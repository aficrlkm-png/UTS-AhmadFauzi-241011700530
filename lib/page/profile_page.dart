import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Data State yang akan diperbarui
  String name = "Ahmad Fauzi";
  String nim = "241011700530";
  String kelas = "04SIFE007 - SABTU";
  String email = "afauzi@mahasiswa.ac.id";

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak bisa membuka $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 1. HEADER & FOTO PROFIL
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 160,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/bg1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(color: Colors.black.withOpacity(0.4)),
              ),
              Positioned(
                bottom: -50,
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: const Color(0xFF39FF14),
                  child: const CircleAvatar(
                    radius: 51,
                    backgroundColor: Color(0xFF1A1F26),
                    backgroundImage: AssetImage('assets/images/zie.png'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),

          // 2. IDENTITAS
          Text(
            name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            "Tangerang, Indonesia",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 25),

          // 3. STATISTIK
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem("248", "Posts"),
              _buildStatItem("12.5K", "Followers"),
              _buildStatItem("894", "Following"),
            ],
          ),
          const SizedBox(height: 30),

          // 4. DETAIL INFORMASI
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle("About Me"),
                const Text(
                  "Mahasiswa Sistem Informasi semester 4 yang fokus pada pengembangan Flutter. Senang membangun aplikasi mobile yang responsif dan estetik. Tertarik dengan UI/UX design dan selalu berusaha meningkatkan skill coding. Selain itu, aktif dalam komunitas teknologi dan sering berbagi pengetahuan melalui blog dan workshop. Motto hidup: \"Code, Create, Inspire.\"",
                  style: TextStyle(color: Colors.grey, height: 1.5),
                ),
                const SizedBox(height: 25),

                _buildSectionTitle("Information"),
                _buildInfoRow(Icons.badge_outlined, "NIM : $nim"),
                _buildInfoRow(Icons.school_outlined, "Kelas : $kelas"),
                _buildInfoRow(Icons.email_outlined, email),
                const SizedBox(height: 25),

                _buildSectionTitle("Skills"),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _buildSkillChip("Flutter"),
                    _buildSkillChip("Dart"),
                    _buildSkillChip("UI/UX"),
                    _buildSkillChip("Firebase"),
                  ],
                ),
                const SizedBox(height: 35),

                // 5. TOMBOL AKSI
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF39FF14),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () async {
                          // Menunggu data balik dari halaman edit
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfilePage(
                                currentName: name,
                                currentNim: nim,
                                currentClass: kelas,
                              ),
                            ),
                          );

                          // Memperbarui state jika data yang dikirim balik tidak kosong
                          if (result != null && result is Map<String, String>) {
                            setState(() {
                              name = result['name'] ?? name;
                              nim = result['nim'] ?? nim;
                              kelas = result['class'] ?? kelas;
                            });
                          }
                        },
                        child: const Text("Edit Profile", style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF39FF14), width: 1.5),
                          foregroundColor: const Color(0xFF39FF14),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () => _showShareSheet(context),
                        child: const Text("Share Profile"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPERS ---
  void _showShareSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF252C36),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(height: 5, width: 40, decoration: BoxDecoration(color: Colors.grey[700], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 20),
            const Text("Bagikan Profil", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 25),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _buildShareOption(Icons.message, "WhatsApp", Colors.green, "https://wa.me/"),
                _buildShareOption(Icons.telegram, "Telegram", Colors.lightBlue, "https://t.me/"),
                _buildShareOption(Icons.link, "Salin Link", Colors.blue, "https://github.com/"),
                _buildShareOption(Icons.share, "Lainnya", Colors.grey, "https://flutter.dev/"),
              
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption(IconData icon, String label, Color color, String url) {
    return GestureDetector(
      onTap: () => _launchURL(url),
      child: SizedBox(
        width: 80,
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF39FF14))),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF39FF14)),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: Colors.white70, fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF39FF14).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.5)),
      ),
      child: Text(label, style: const TextStyle(color: Color(0xFF39FF14), fontSize: 12)),
    );
  }
}