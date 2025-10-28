import 'package:flutter/material.dart';
import 'pages/daftar_dosen.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Dosen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD29AD2)),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: const DaftarDosenPage(),
    );
  }
}
