import 'package:flutter/material.dart';

class CVPage extends StatelessWidget {
  final Map<String, dynamic> userData;
  const CVPage({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    const Color mainBlue = Color(0xFF1E88E5);

    return Scaffold(
      appBar: AppBar(title: const Text("PROFESSIONAL PROFILE"), backgroundColor: mainBlue, foregroundColor: Colors.white),
      body: Row(
        children: [
          // --- SISI KIRI (SIDEBAR BIRU) ---
          Expanded(
            flex: 4,
            child: Container(
              color: mainBlue,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const CircleAvatar(radius: 60, backgroundImage: AssetImage('assets/images/zie.png')),
                  const SizedBox(height: 20),
                  Text(userData['nama'].toUpperCase(), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(userData['role'], style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider(color: Colors.white30)),
                  
                  _buildContactItem(Icons.location_on, userData['alamat']),
                  _buildContactItem(Icons.phone, userData['telp']),
                  _buildContactItem(Icons.email, userData['email']),
                  
                  const Spacer(),
                  const Align(alignment: Alignment.centerLeft, child: Text("EDUCATION", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  const SizedBox(height: 10),
                  Text(userData['pendidikan'], style: const TextStyle(color: Colors.white, fontSize: 11)),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // --- SISI KANAN (KONTEN PUTIH) ---
          Expanded(
            flex: 6,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("PROFESSIONAL SUMMARY", mainBlue),
                  Text(userData['summary'], textAlign: TextAlign.justify, style: const TextStyle(fontSize: 12)),
                  
                  const SizedBox(height: 25),
                  _buildSectionTitle("TECHNICAL SKILLS", mainBlue),
                  Wrap(
                    spacing: 8,
                    children: userData['skills'].split(',').map<Widget>((s) => Chip(label: Text(s.trim(), style: const TextStyle(fontSize: 10)))).toList(),
                  ),
                  
                  const SizedBox(height: 25),
                  _buildSectionTitle("FEATURED PROJECTS", mainBlue),
                  _buildProjectItem("Aplikasi Penggajian", "Java Swing GUI", "Membangun sistem otomasi hitung gaji berbasis golongan."),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14)),
        const Divider(thickness: 1),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11))),
        ],
      ),
    );
  }

  Widget _buildProjectItem(String title, String tech, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        Text(tech, style: const TextStyle(color: Colors.grey, fontSize: 10, fontStyle: FontStyle.italic)),
        Text("- $desc", style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}