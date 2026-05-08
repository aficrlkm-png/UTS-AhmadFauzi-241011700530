import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final String currentName;
  final String currentNim;
  final String currentClass;

  const EditProfilePage({
    super.key,
    required this.currentName,
    required this.currentNim,
    required this.currentClass,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController nimController;
  late TextEditingController classController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    nimController = TextEditingController(text: widget.currentNim);
    classController = TextEditingController(text: widget.currentClass);
  }

  @override
  void dispose() {
    nameController.dispose();
    nimController.dispose();
    classController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1F26),
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF39FF14),
                child: CircleAvatar(
                  radius: 47,
                  backgroundImage: AssetImage('assets/images/zie.png'),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("Ubah Foto", style: TextStyle(color: Color(0xFF39FF14))),
              ),
              const SizedBox(height: 20),
              
              _buildTextField("Nama Lengkap", nameController),
              const SizedBox(height: 15),
              _buildTextField("NIM", nimController),
              const SizedBox(height: 15),
              _buildTextField("Kelas", classController),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39FF14),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    // Mengirimkan data kembali ke ProfilePage
                    Navigator.pop(context, {
                      'name': nameController.text,
                      'nim': nimController.text,
                      'class': classController.text,
                    });
                  },
                  child: const Text("Simpan Perubahan", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF39FF14)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFF39FF14)),
          borderRadius: BorderRadius.circular(10),
        ),
        filled: true,
        fillColor: const Color(0xFF252C36),
      ),
    );
  }
}