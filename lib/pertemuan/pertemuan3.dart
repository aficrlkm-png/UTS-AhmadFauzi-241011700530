import 'package:flutter/material.dart';

// --- HALAMAN 1: FORM PRODUK (INPUT) ---
class IntentPage extends StatefulWidget {
  const IntentPage({super.key});

  @override
  State<IntentPage> createState() => _IntentPageState();
}

class _MirrorInputDecoration {
  static InputDecoration style(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF39FF14), size: 20),
      labelStyle: const TextStyle(color: Colors.white60),
      filled: true,
      fillColor: const Color(0xFF1E293B),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF39FF14), width: 2),
      ),
    );
  }
}

class _IntentPageState extends State<IntentPage> {
  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Form Entry Produk"),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Tambah Produk Baru",
              style: TextStyle(
                fontSize: 22, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFF39FF14)
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Isi detail produk di bawah ini untuk disimpan ke sistem.",
              style: TextStyle(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 32),
            
            // Input Fields
            TextField(
              controller: _kodeController,
              style: const TextStyle(color: Colors.white),
              decoration: _MirrorInputDecoration.style("Kode Produk", Icons.qr_code_scanner),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _namaController,
              style: const TextStyle(color: Colors.white),
              decoration: _MirrorInputDecoration.style("Nama Produk", Icons.inventory_2_outlined),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _hargaController,
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
              decoration: _MirrorInputDecoration.style("Harga Produk", Icons.payments_outlined),
            ),
            const SizedBox(height: 40),

            // Button Simpan
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF39FF14),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 8,
                  shadowColor: const Color(0xFF39FF14).withOpacity(0.4),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailProdukPage(
                        kode: _kodeController.text,
                        nama: _namaController.text,
                        harga: _hargaController.text,
                      ),
                    ),
                  );
                },
                child: const Text("SIMPAN DATA", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- HALAMAN 2: DETAIL PRODUK (RESULT) ---
class DetailProdukPage extends StatelessWidget {
  final String kode;
  final String nama;
  final String harga;

  const DetailProdukPage({
    super.key,
    required this.kode,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Summary Detail"),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Konfirmasi Data",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF39FF14)),
            ),
            const SizedBox(height: 30),
            
            // Detail Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF39FF14).withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  _buildDetailRow("ID PRODUK", kode),
                  const Divider(color: Colors.white10, height: 30),
                  _buildDetailRow("NAMA", nama),
                  const Divider(color: Colors.white10, height: 30),
                  _buildDetailRow("NOMINAL", "Rp $harga"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }
}