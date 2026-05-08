import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  _CompleteRadioButtonFormState createState() => _CompleteRadioButtonFormState();
}

class _CompleteRadioButtonFormState extends State<RadiobuttonPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedJob;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Data sumber untuk pilihan pekerjaan
  final List<Map<String, dynamic>> _jobOptions = [
    {'value': 'Admin', 'icon': Icons.support_agent, 'color': const Color(0xFF2196F3)},
    {'value': 'Guru', 'icon': Icons.school, 'color': const Color(0xFFF9C27B)},
    {'value': 'Programmer', 'icon': Icons.code, 'color': const Color(0xFF4CAF50)},
    {'value': 'Pengusaha', 'icon': Icons.business, 'color': const Color(0xFFF44336)},
    {'value': 'Desainer', 'icon': Icons.design_services, 'color': const Color(0xFF00BCD4)},
  ];

  final List<Map<String, dynamic>> _workTypeOptions = [
    {'value': 'Full Time', 'subtitle': 'Bekerja 40 jam/minggu', 'icon': Icons.work, 'color': const Color(0xFF00897B)},
    {'value': 'Part Time', 'subtitle': 'Bekerja < 40 jam/minggu', 'icon': Icons.access_time, 'color': const Color(0xFF0288D1)},
    {'value': 'Freelance', 'subtitle': 'Pekerja lepas', 'icon': Icons.laptop, 'color': const Color(0xFF7B1FA2)},
    {'value': 'Kontrak', 'subtitle': 'Perjanjian waktu tertentu', 'icon': Icons.description, 'color': const Color(0xFFE65100)},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedGender == null || _selectedJob == null || _selectedWorkType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Harap lengkapi semua pilihan')),
        );
        return;
      }
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('Data Tersimpan', style: TextStyle(color: Color(0xFF39FF14))),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildResultRow('Nama', _namaController.text),
              _buildResultRow('Gender', _selectedGender!),
              _buildResultRow('Pekerjaan', _selectedJob!),
              _buildResultRow('Tipe', _selectedWorkType!),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup', style: TextStyle(color: Color(0xFF39FF14))),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.bold)),
          Expanded(child: Text(value, style: const TextStyle(color: Colors.white))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Professional Form', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
        elevation: 0,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('DATA DIRI', Icons.person_outline),
                _buildModernTextField(_namaController, 'Nama Lengkap', Icons.badge_outlined),
                const SizedBox(height: 16),
                _buildModernTextField(_umurController, 'Umur', Icons.cake_outlined, isNumber: true),
                
                const SizedBox(height: 30),
                _buildSectionTitle('JENIS KELAMIN', Icons.wc_outlined),
                Row(
                  children: [
                    Expanded(child: _buildGenderCard('Laki-laki', Icons.male, const Color(0xFF2196F3))),
                    const SizedBox(width: 16),
                    Expanded(child: _buildGenderCard('Perempuan', Icons.female, const Color(0xFFE91E63))),
                  ],
                ),

                const SizedBox(height: 30),
                _buildSectionTitle('BIDANG PEKERJAAN', Icons.work_outline),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _jobOptions.map((job) => _buildJobChip(job)).toList(),
                ),

                const SizedBox(height: 30),
                _buildSectionTitle('TIPE KERJA', Icons.business_center_outlined),
                ..._workTypeOptions.map((work) => _buildWorkTile(work)),

                const SizedBox(height: 40),
                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF39FF14), size: 20),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        ],
      ),
    );
  }

  Widget _buildModernTextField(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      validator: (v) => v!.isEmpty ? 'Harap isi $label' : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: const Color(0xFF39FF14)),
        filled: true,
        fillColor: const Color(0xFF1E293B),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF39FF14))),
      ),
    );
  }

  Widget _buildGenderCard(String value, IconData icon, Color color) {
    bool isSelected = _selectedGender == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedGender = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.15) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? color : Colors.transparent, width: 2),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? color : Colors.white24, size: 32),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(color: isSelected ? Colors.white : Colors.white24, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  // FIXED: Fungsi untuk merender Chip dengan Ikon
  Widget _buildJobChip(Map<String, dynamic> job) {
    bool isSelected = _selectedJob == job['value'];
    return ChoiceChip(
      avatar: Icon(
        job['icon'], 
        size: 18, 
        color: isSelected ? Colors.black : job['color']
      ),
      label: Text(job['value']),
      selected: isSelected,
      onSelected: (s) => setState(() => _selectedJob = s ? job['value'] : null),
      selectedColor: job['color'],
      backgroundColor: const Color(0xFF1E293B),
      labelStyle: TextStyle(
        color: isSelected ? Colors.black : Colors.white70,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isSelected ? job['color'] : Colors.transparent),
      ),
    );
  }

  Widget _buildWorkTile(Map<String, dynamic> work) {
    bool isSelected = _selectedWorkType == work['value'];
    return RadioListTile<String>(
      value: work['value'],
      groupValue: _selectedWorkType,
      onChanged: (v) => setState(() => _selectedWorkType = v),
      title: Text(work['value'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      subtitle: Text(work['subtitle'], style: const TextStyle(color: Colors.white38, fontSize: 12)),
      secondary: Icon(work['icon'], color: isSelected ? work['color'] : Colors.white24),
      activeColor: const Color(0xFF39FF14),
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: const Color(0xFF39FF14).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))
        ],
      ),
      child: ElevatedButton(
        onPressed: _submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF39FF14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: const Text(
          'KONFIRMASI PENDAFTARAN',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, letterSpacing: 1.1),
        ),
      ),
    );
  }
}