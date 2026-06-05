import 'package:flutter/material.dart';

class TugasPage extends StatefulWidget {
  const TugasPage({super.key});

  @override
  State<TugasPage> createState() => _TugasPageState();
}

class _TugasPageState extends State<TugasPage> {
  List<Map<String, dynamic>> tugas = [
    {
      "judul": "Input Data Pelanggan",
      "tanggal": "05 Juni 2026",
      "selesai": true,
    },
    {
      "judul": "Membuat Dokumentasi Sistem",
      "tanggal": "06 Juni 2026",
      "selesai": false,
    },
    {
      "judul": "Menyusun Laporan Mingguan",
      "tanggal": "07 Juni 2026",
      "selesai": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tugas"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            tugas.add({
              "judul": "Tugas Baru",
              "tanggal": "Hari Ini",
              "selesai": false,
            });
          });
        },
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: tugas.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Checkbox(
                value: tugas[index]["selesai"],
                onChanged: (value) {
                  setState(() {
                    tugas[index]["selesai"] = value;
                  });
                },
              ),
              title: Text(
                tugas[index]["judul"],
                style: TextStyle(
                  decoration: tugas[index]["selesai"]
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              subtitle: Text(
                "Deadline : ${tugas[index]["tanggal"]}",
              ),
              trailing: Icon(
                tugas[index]["selesai"]
                    ? Icons.check_circle
                    : Icons.pending,
                color: tugas[index]["selesai"]
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
          );
        },
      ),
    );
  }
}