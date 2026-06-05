import 'package:flutter/material.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jadwal Magang"),
      ),
      body: ListView(
        children: const [
          ListTile(
            title: Text("Senin"),
            subtitle: Text("Input Data"),
          ),
          ListTile(
            title: Text("Selasa"),
            subtitle: Text("Dokumentasi"),
          ),
          ListTile(
            title: Text("Rabu"),
            subtitle: Text("Arsip Dokumen"),
          ),
          ListTile(
            title: Text("Kamis"),
            subtitle: Text("Rekap Data"),
          ),
          ListTile(
            title: Text("Jumat"),
            subtitle: Text("Laporan Mingguan"),
          ),
        ],
      ),
    );
  }
}