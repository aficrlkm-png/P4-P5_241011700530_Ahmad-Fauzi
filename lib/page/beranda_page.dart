import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:p4toast_alert/page/form_input_page.dart'; // Pastikan path benar
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(Map<String, dynamic>) onUpdate; 

  const BerandaPage({super.key, required this.userData, required this.onUpdate});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  // Kita gunakan Map sebagai penyimpan sementara agar sinkron dengan Profile
  Map<String, dynamic>? localData;

  @override
  void initState() {
    super.initState();
    localData = widget.userData; // Inisialisasi dengan data awal
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4", style: TextStyle(color: Colors.white)), 
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.description, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 20),
            
            // 1. TOMBOL SUBMIT (Masuk ke Form & Kirim ke Profile)
            _buildActionIcon(
              label: "Submit Data CV",
              color: Colors.green,
              onTap: () async {
                // Menunggu hasil Map dari form input
                final dynamic result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FormInputPage(currentData: widget.userData, onFinalSubmit: (Map<String, dynamic> p1) {  },),
                  ),
                );

                // Jika user menekan Simpan di FormInputPage
                if (result != null && result is Map<String, dynamic>) {
                  setState(() {
                    localData = result;
                  });
                  
                  // KIRIM DATA KE MAIN.DART (Agar ProfilePage terupdate)
                  widget.onUpdate(result); 

                  CherryToast.success(
                    title: const Text("Data Berhasil Disimpan", style: TextStyle(fontWeight: FontWeight.bold)),
                  ).show(context);
                }
              },
            ),

            const SizedBox(height: 12),

            // 2. TOMBOL DELETE (Reset Data)
_buildActionIcon(
  label: "Delete Data",
  color: Colors.red,
  onTap: () {
    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.warning,
      title: AlertTitleText("Hapus Data?"),
      content: AlertContentText("Data akan dikembalikan ke setelan awal."),
      onConfirmButtonPressed: (ctx) {
        // --- PERBAIKAN DI SINI ---
        
        // 1. Buat Map data kosong atau default
        Map<String, dynamic> dataKosong = {
          "nama": "Ahmad Fauzi", // atau dikosongkan ""
          "role": "Flutter Software Engineer",
          "email": "",
          "telp": "",
          "alamat": "",
          "pendidikan": "",
          "summary": "",
          "skills": "",
        };

        setState(() {
          localData = null; // Menghapus tampilan di Beranda
        });

        // 2. BERITAHU main.dart agar ProfilePage ikut berubah
        widget.onUpdate(dataKosong); 

        Navigator.pop(ctx);
        CherryToast.success(title: const Text("Data Berhasil Direset")).show(context);
      },
    );
  },
),

            const SizedBox(height: 12),

            // 3. TOMBOL SHOW DIALOG
            _buildActionIcon(
              label: "Lihat Status",
              color: Colors.blueGrey,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Status Data"),
                    content: Text(
                      localData != null 
                      ? "Data atas nama ${localData!['nama']} sudah siap ditampilkan di Profil." 
                      : "Belum ada data baru yang disubmit."
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup")),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon({required String label, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 200, // Ukuran lebih lebar agar teks tidak terpotong
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: color, 
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))
          ]
        ),
        child: Center(
          child: Text(
            label, 
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
          )
        ),
      ),
    );
  }
}