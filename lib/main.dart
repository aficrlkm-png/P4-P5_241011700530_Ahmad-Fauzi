import 'package:flutter/material.dart';
import 'package:p4toast_alert/page/beranda_page.dart';
import 'package:p4toast_alert/page/profile_page.dart';
import 'package:p4toast_alert/page/list_page.dart'; 
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  // Data utama yang akan diedit di Beranda dan ditampilkan di Profile/CV
  Map<String, dynamic> userData = {
    "nama": "Ahmad Fauzi",
    "role": "Flutter Software Engineer",
    "email": "ahmad.fauzi@email.com",
    "telp": "+62 812-3456-7890",
    "alamat": "Tangerang, Indonesia",
    "pendidikan": "Bachelor of Informatics\nUniversitas Global Jaya\n2019 - 2023",
    "summary": "Hasil kerja keras saya adalah membuat sebuah aplikasi penggajian berbasis GUI Java Swing.",
    "skills": "Flutter, Dart, Firebase, Java Swing, REST API, Git",
  };

  @override
  Widget build(BuildContext context) {
    // List halaman didefinisikan di sini agar selalu mendapat 'userData' terbaru
    final List<Widget> _pages = [
      BerandaPage(
        userData: userData, 
        onUpdate: (newData) {
          setState(() {
            userData = newData;
            currentPage = 1; // Otomatis pindah ke Profile setelah submit
          });
        },
      ),
      ProfilePage(userData: userData),
      ListPage(userData: userData),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        // Menggunakan IndexedStack agar posisi scroll di List tidak hilang saat pindah tab
        body: IndexedStack(
          index: currentPage,
          children: _pages,
        ),
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.orange,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List"),
              selectedColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}