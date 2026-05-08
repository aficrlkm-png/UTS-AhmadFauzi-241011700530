import 'package:flutter/material.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _kelasController = TextEditingController();

  // State untuk Checkbox Hobi
  Map<String, bool> hobbies = {
    'Membaca': false,
    'Olahraga': false,
    'Musik': false,
    'Game': false,
    'Traveling': false,
  };

  bool _setujuSyarat = false;

  void _tampilkanDialogSukses() {
    List<String> hobiTerpilih = [];
    hobbies.forEach((key, value) {
      if (value) hobiTerpilih.add(key);
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFF39FF14),
              radius: 30,
              child: Icon(Icons.check_rounded, color: Colors.black, size: 40),
            ),
            const SizedBox(height: 20),
            const Text(
              'Registrasi Berhasil',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF39FF14)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(color: Colors.white10),
            ),
            _buildInfoRow(Icons.person_outline, 'Nama', _namaController.text),
            _buildInfoRow(Icons.tag, 'NIM', _nimController.text),
            _buildInfoRow(Icons.class_outlined, 'Kelas', _kelasController.text),
            _buildInfoRow(Icons.favorite_outline, 'Hobi', hobiTerpilih.isEmpty ? "-" : hobiTerpilih.join(', ')),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF39FF14),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('SELESAI', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: const Text('Form Registrasi Hobi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Section Data Diri
            _buildSectionCard(
              title: 'Informasi Mahasiswa',
              color: const Color(0xFF39FF14),
              child: Column(
                children: [
                  _buildTextField(_namaController, 'Nama Lengkap', Icons.person_outline),
                  const SizedBox(height: 16),
                  _buildTextField(_nimController, 'NIM', Icons.badge_outlined),
                  const SizedBox(height: 16),
                  _buildTextField(_kelasController, 'Kelas', Icons.school_outlined),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Section Hobi
            _buildSectionCard(
              title: 'Minat & Hobi',
              subtitle: 'Pilih hobi yang Anda sukai',
              color: const Color(0xFF39FF14),
              child: Column(
                children: hobbies.keys.map((String key) {
                  return Theme(
                    data: ThemeData(unselectedWidgetColor: Colors.white24),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(key, style: const TextStyle(color: Colors.white, fontSize: 15)),
                      value: hobbies[key],
                      activeColor: const Color(0xFF39FF14),
                      checkColor: Colors.black,
                      onChanged: (bool? value) {
                        setState(() => hobbies[key] = value!);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Syarat & Ketentuan
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(15),
              ),
              child: CheckboxListTile(
                title: const Text(
                  'Saya menyetujui semua syarat & ketentuan',
                  style: TextStyle(fontSize: 13, color: Colors.white70),
                ),
                value: _setujuSyarat,
                activeColor: const Color(0xFF39FF14),
                onChanged: (value) => setState(() => _setujuSyarat = value!),
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Daftar
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _setujuSyarat ? _tampilkanDialogSukses : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF39FF14),
                  disabledBackgroundColor: Colors.white10,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 8,
                ),
                child: Text(
                  'DAFTAR MAHASISWA',
                  style: TextStyle(
                    color: _setujuSyarat ? Colors.black : Colors.white24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, String? subtitle, required Widget child, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 4, height: 18, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.white38)),
          ],
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: const Color(0xFF39FF14), size: 20),
        filled: true,
        fillColor: const Color(0xFF0F172A),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF39FF14))),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF39FF14)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11)),
              Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}