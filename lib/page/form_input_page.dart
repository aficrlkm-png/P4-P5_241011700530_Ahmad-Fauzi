import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class FormInputPage extends StatelessWidget {
  final Map<String, dynamic> currentData;
  final Function(Map<String, dynamic>) onFinalSubmit;

  FormInputPage({super.key, required this.currentData, required this.onFinalSubmit});

  // Controller untuk setiap field CV
  final controllers = {
    'nama': TextEditingController(),
    'role': TextEditingController(),
    'email': TextEditingController(),
    'telp': TextEditingController(),
    'alamat': TextEditingController(),
    'pendidikan': TextEditingController(),
    'summary': TextEditingController(),
    'skills': TextEditingController(),
  };

  @override
  Widget build(BuildContext context) {
    // Mengisi nilai awal controller dari data yang sudah ada
    controllers.forEach((key, controller) => controller.text = currentData[key] ?? "");

    return Scaffold(
      appBar: AppBar(title: const Text("Input Detail CV")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildField(controllers['nama']!, "Nama Lengkap"),
            _buildField(controllers['role']!, "Pekerjaan (Role)"),
            _buildField(controllers['email']!, "Email"),
            _buildField(controllers['telp']!, "Nomor Telepon"),
            _buildField(controllers['alamat']!, "Alamat Domisili"),
            _buildField(controllers['pendidikan']!, "Pendidikan", maxLines: 3),
            _buildField(controllers['summary']!, "Professional Summary", maxLines: 4),
            _buildField(controllers['skills']!, "Skills "),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50), backgroundColor: Colors.green),
              onPressed: () {
                // Simpan semua input ke dalam Map
                Map<String, dynamic> result = {};
                controllers.forEach((key, controller) => result[key] = controller.text);
                
                onFinalSubmit(result);
                Navigator.pop(context);
              },
              child: const Text("SIMPAN & TERBITKAN CV", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }
}