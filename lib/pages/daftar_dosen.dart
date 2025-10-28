import 'package:flutter/material.dart';
import '../models/dosen_model.dart';
import 'detail_dosen_page.dart';
import 'tambah_dosen.dart';

class DaftarDosenPage extends StatefulWidget {
  const DaftarDosenPage({super.key});

  @override
  State<DaftarDosenPage> createState() => _DaftarDosenPageState();
}

class _DaftarDosenPageState extends State<DaftarDosenPage> {
  // Master list of lecturers
  final List<Dosen> _masterDaftarDosen = [
    Dosen(
      nama: 'ADE NOVIA MAULANA, M.Sc.',
      nidn: '198811012018011001',
      prodi: 'Sistem Informasi',
      email: 'ade.novia@uinjambi.ac.id',
      fotoUrl: 'assets/images/ade_novia.png', // Path lokal
      jabatan: 'Lektor',
      keahlian: 'Fokus: Interaksi Manusia & Komputer',
    ),
    Dosen(
      nama: 'AHMAD NASUKHA, S.Hum., M.S.I',
      nidn: '198807222022031001',
      prodi: 'Sistem Informasi',
      email: 'ahmad.nasukha@uinjambi.ac.id',
      fotoUrl: 'assets/images/ahmad_nasukha.png', // Path lokal
      jabatan: 'Asisten Ahli',
      keahlian: 'Fokus: Sistem Informasi Studi Islam',
    ),
    Dosen(
      nama: 'ANDREO YUDERTHA, M.Eng.',
      nidn: '198907262020121006',
      prodi: 'Sistem Informasi',
      email: 'andreo.yudertha@uinjambi.ac.id',
      fotoUrl: 'assets/images/andreo_yudertha.png', // Path lokal
      jabatan: 'Lektor',
      keahlian: 'Fokus: Rekayasa Perangkat Lunak',
    ),
    Dosen(
      nama: 'EFITRA, M.Kom',
      nidn: '199112262019031013',
      prodi: 'Sistem Informasi',
      email: 'efitra@uinjambi.ac.id',
      fotoUrl: 'assets/images/efitra.png', // Path lokal
      jabatan: 'Lektor Kepala',
      keahlian: 'Fokus: Data Mining & Machine Learning',
    ),
    Dosen(
      nama: 'Fatima Felawati, S.Kom.,M.Kom',
      nidn: '199305112025052004',
      prodi: 'Sistem Informasi',
      email: 'fatima.f@uinjambi.ac.id',
      fotoUrl: 'assets/images/fatima_felawati.png', // Path lokal
      jabatan: 'Asisten Ahli',
      keahlian: 'Fokus: Keamanan Siber',
    ),
    Dosen(
      nama: 'HERY AFRIYADI, SE., S.Kom,M.Si',
      nidn: '197104152000121001',
      prodi: 'Sistem Informasi',
      email: 'hery.afriyadi@uinjambi.ac.id',
      fotoUrl: 'assets/images/hery_afriyadi.png', // Path lokal
      jabatan: 'Guru Besar',
      keahlian: 'Fokus: Sistem Informasi Manajemen',
    ),
    Dosen(
      nama: 'Heru Kurniawan, S.Kom., M.Kom',
      nidn: '199007292025061003',
      prodi: 'Sistem Informasi',
      email: 'heru.kurniawan@uinjambi.ac.id',
      fotoUrl: 'assets/images/heru_kurniawan.png', // Path lokal
      jabatan: 'Lektor',
      keahlian: 'Fokus: Arsitektur Enterprise',
    ),
  ];

  // State variables for searching
  late List<Dosen> _filteredDosen;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredDosen = List.from(_masterDaftarDosen);
    _searchController.addListener(_filterDosen);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterDosen() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredDosen = _masterDaftarDosen.where((dosen) {
        return dosen.nama.toLowerCase().contains(query) ||
            dosen.prodi.toLowerCase().contains(query) ||
            dosen.keahlian.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _saveDosen(Dosen dosen) {
    setState(() {
      final index = _masterDaftarDosen.indexWhere((d) => d.email == dosen.email);
      if (index != -1) {
        _masterDaftarDosen[index] = dosen; // Update
      } else {
        _masterDaftarDosen.add(dosen); // Add
      }
      _filterDosen(); // Re-apply filter
    });
  }

  void _hapusDosen(Dosen dosen) {
    setState(() {
      _masterDaftarDosen.remove(dosen);
      _filterDosen(); // Re-apply filter
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          _buildSummary(),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredDosen.length,
              itemBuilder: (context, index) {
                return _buildDosenItem(context, _filteredDosen[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TambahDosenPage(onSave: _saveDosen),
            ),
          );
        },
        backgroundColor: const Color(0xFF2575FC),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Profil Dosen', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          Text('Fakultas Sains dan Teknologi', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () {},
        ),
      ],
      elevation: 0,
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Cari dosen, prodi, atau keahlian',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    // Implement filter logic later
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _chip('Semua', isSelected: true),
          _chip('Profesor'),
          _chip('Lektor'),
          _chip('Asisten'),
        ],
      ),
    );
  }

  Widget _chip(String label, {bool isSelected = false}) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {},
      backgroundColor: Colors.grey[200],
      selectedColor: const Color(0xFFE3F2FD),
      labelStyle: TextStyle(color: isSelected ? Colors.blue[800] : Colors.black),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.blue[50],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Ditemukan ${_filteredDosen.length} Dosen',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[800]),
          ),
          Icon(Icons.people_alt_outlined, color: Colors.blue[800]),
        ],
      ),
    );
  }

  Widget _buildDosenItem(BuildContext context, Dosen dosen) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailDosenPage(dosen: dosen)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(dosen.fotoUrl), // Diubah ke AssetImage
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dosen.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(dosen.jabatan, style: TextStyle(color: Colors.blue[800], fontSize: 12)),
                  ),
                  const SizedBox(height: 4),
                  Text(dosen.keahlian, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey, size: 20),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TambahDosenPage(
                          onSave: _saveDosen,
                          dosenToEdit: dosen,
                        ),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Hapus Dosen'),
                          content: Text('Yakin ingin menghapus data ${dosen.nama}?'),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Batal'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            TextButton(
                              child: const Text('Hapus', style: TextStyle(color: Colors.redAccent)),
                              onPressed: () {
                                _hapusDosen(dosen);
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
