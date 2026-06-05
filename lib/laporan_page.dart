import 'package:flutter/material.dart';

class LaporanPage extends StatefulWidget {
  const LaporanPage({super.key});

  @override
  State<LaporanPage> createState() => _LaporanPageState();
}

class _LaporanPageState extends State<LaporanPage> {
  final kegiatanController = TextEditingController();

  final List<String> laporan = [];

  void simpan() {
    setState(() {
      laporan.add(kegiatanController.text);
      kegiatanController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laporan Harian"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: kegiatanController,
              decoration: const InputDecoration(
                labelText: "Kegiatan Hari Ini",
              ),
            ),
            ElevatedButton(
              onPressed: simpan,
              child: const Text("Simpan"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: laporan.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(laporan[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}