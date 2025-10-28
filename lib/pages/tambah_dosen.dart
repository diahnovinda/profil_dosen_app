import 'package:flutter/material.dart';
import '../models/dosen_model.dart';

class TambahDosenPage extends StatefulWidget {
  final Dosen? dosenToEdit;
  final Function(Dosen) onSave;

  const TambahDosenPage({
    super.key,
    required this.onSave,
    this.dosenToEdit,
  });

  @override
  State<TambahDosenPage> createState() => _TambahDosenPageState();
}

class _TambahDosenPageState extends State<TambahDosenPage> {
  final TextEditingController nidnController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController prodiController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fotoController = TextEditingController();
  final TextEditingController jabatanController = TextEditingController();
  final TextEditingController keahlianController = TextEditingController();

  bool get isEditing => widget.dosenToEdit != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      final dosen = widget.dosenToEdit!;
      nidnController.text = dosen.nidn;
      namaController.text = dosen.nama;
      prodiController.text = dosen.prodi;
      emailController.text = dosen.email;
      fotoController.text = dosen.fotoUrl;
      jabatanController.text = dosen.jabatan;
      keahlianController.text = dosen.keahlian;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Dosen' : 'Tambah Dosen',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField(namaController, 'Nama Dosen'),
              _buildTextField(nidnController, 'NIDN'),
              _buildTextField(emailController, 'Email', readOnly: isEditing),
              _buildTextField(prodiController, 'Program Studi'),
              _buildTextField(jabatanController, 'Jabatan'),
              _buildTextField(keahlianController, 'Keahlian'),
              _buildTextField(fotoController, 'URL Foto'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  final newDosen = Dosen(
                    nama: namaController.text,
                    nidn: nidnController.text,
                    email: isEditing ? widget.dosenToEdit!.email : emailController.text,
                    prodi: prodiController.text,
                    jabatan: jabatanController.text,
                    keahlian: keahlianController.text,
                    fotoUrl: fotoController.text.isEmpty
                        ? 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png'
                        : fotoController.text,
                  );
                  widget.onSave(newDosen);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2575FC),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: Text(
                  isEditing ? 'Update' : 'Simpan',
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: readOnly ? Colors.grey : Colors.blueGrey),
          filled: true,
          fillColor: readOnly ? Colors.grey[200] : Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF2575FC)),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
