import 'package:flutter/material.dart';
import '../models/dosen_model.dart';

class DetailDosenPage extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // For Info, Akademik, Penelitian
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 250.0,
                floating: false,
                pinned: true,
                stretch: true,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: Text(dosen.nama, style: const TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold)),
                  background: _buildHeader(context),
                ),
                backgroundColor: const Color(0xFF2575FC),
                actions: [
                  IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
                ],
              ),
            ];
          },
          body: Column(
            children: [
              _buildActionButtons(),
              const TabBar(
                tabs: [Tab(text: 'Info'), Tab(text: 'Akademik'), Tab(text: 'Penelitian')],
                labelColor: Color(0xFF2575FC),
                unselectedLabelColor: Colors.grey,
                indicatorColor: Color(0xFF2575FC),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildInfoTab(),
                    const Center(child: Text('Informasi Akademik', style: TextStyle(color: Colors.grey))),
                    const Center(child: Text('Riwayat Penelitian', style: TextStyle(color: Colors.grey))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 50), // Adjust for status bar
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(dosen.fotoUrl), // Diubah ke AssetImage
          ),
          const SizedBox(height: 12),
          Text(dosen.nama, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(dosen.jabatan, style: const TextStyle(color: Colors.white, fontSize: 14)),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _actionButton(Icons.email_outlined, 'Email'),
          _actionButton(Icons.call_outlined, 'Call'),
          _actionButton(Icons.chat_bubble_outline, 'Chat'),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue[700], size: 30),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.blue[700], fontSize: 12)),
      ],
    );
  }

  Widget _buildInfoTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _infoSection('Informasi Dasar', [
          _infoTile(Icons.perm_identity, dosen.nidn),
          _infoTile(Icons.email_outlined, dosen.email),
        ]),
        _infoSection('Keahlian', [
          _infoTile(Icons.star_outline, dosen.keahlian),
        ]),
      ],
    );
  }

  Widget _infoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[600],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ),
        ...children,
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _infoTile(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey[600]),
        title: Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 15)),
      ),
    );
  }
}
