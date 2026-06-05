import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const CatatanMagangApp());
}

class CatatanMagangApp extends StatelessWidget {
  const CatatanMagangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catatan Magang',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const LoginPage(),
    );
  }
}