import 'package:flutter/material.dart';

class ToastDialogPage extends StatefulWidget {
  const ToastDialogPage({super.key});

  @override
  State<ToastDialogPage> createState() => _ToastDialogPageState();
}

class _ToastDialogPageState extends State<ToastDialogPage> {
  // Variabel status lokal
  String _statusData = "Belum ada data";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Latar belakang gelap sesuai tema utama
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        title: const Text("Interaksi & Dialog"),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon Header dengan efek Neon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF22C55E).withOpacity(0.1),
                ),
                child: const Icon(Icons.bolt_rounded, size: 80, color: Color(0xFF22C55E)),
              ),
              const SizedBox(height: 10),
              const Text(
                "Feedback UI",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "Latihan SnackBar dan AlertDialog",
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 50),
              
              // 1. TOMBOL SUBMIT (Neon Green)
              _buildActionButton(
                label: "SUBMIT DATA",
                color: const Color(0xFF39FF14),
                textColor: Colors.black,
                icon: Icons.upload_file_rounded,
                onTap: () {
                  setState(() {
                    _statusData = "Data tersimpan di sistem.";
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Data Berhasil Disubmit!", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      backgroundColor: const Color(0xFF39FF14),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 2. TOMBOL DELETE (Dark Red Accent)
              _buildActionButton(
                label: "DELETE DATA",
                color: const Color(0xFF1E293B),
                textColor: Colors.redAccent,
                icon: Icons.delete_outline_rounded,
                borderColor: Colors.redAccent.withOpacity(0.5),
                onTap: () {
                  _showCustomDialog(
                    context,
                    title: "Hapus Data?",
                    content: "Aksi ini akan menghapus status data sementara dari memori.",
                    confirmLabel: "HAPUS",
                    onConfirm: () {
                      setState(() {
                        _statusData = "Belum ada data";
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
              const SizedBox(height: 20),

              // 3. TOMBOL STATUS (Grey/Glass Style)
              _buildActionButton(
                label: "LIHAT STATUS",
                color: const Color(0xFF334155),
                textColor: Colors.white,
                icon: Icons.info_outline_rounded,
                onTap: () {
                  _showCustomDialog(
                    context,
                    title: "Status Saat Ini",
                    content: _statusData,
                    confirmLabel: "OK",
                    onConfirm: () => Navigator.pop(context),
                    isSingleAction: true,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // REUSABLE ACTION BUTTON
  Widget _buildActionButton({
    required String label, 
    required Color color, 
    required Color textColor,
    required IconData icon,
    required VoidCallback onTap,
    Color? borderColor,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        icon: Icon(icon, color: textColor, size: 20),
        label: Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
        ),
        onPressed: onTap,
      ),
    );
  }

  // CUSTOM MODERN DIALOG
  void _showCustomDialog(BuildContext context, {
    required String title, 
    required String content, 
    required String confirmLabel,
    required VoidCallback onConfirm,
    bool isSingleAction = false,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(title, style: const TextStyle(color: Color(0xFF39FF14), fontWeight: FontWeight.bold)),
        content: Text(content, style: const TextStyle(color: Colors.white70)),
        actions: [
          if (!isSingleAction)
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("BATAL", style: TextStyle(color: Colors.white38)),
            ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF22C55E), foregroundColor: Colors.black),
            onPressed: onConfirm,
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }
}