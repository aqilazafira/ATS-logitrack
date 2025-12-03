import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Aplikasi utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LogiTrack - Pengiriman',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PengirimanPage(),
    );
  }
}

// Halaman utama yang menampilkan item pengiriman
class PengirimanPage extends StatelessWidget {
  const PengirimanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengiriman'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(12.0),
        child: ItemPengiriman(), // memanggil widget sesuai instruksi soal
      ),
    );
  }
}

// ============================
// Widget Jawaban Soal 1
// ============================

class ItemPengiriman extends StatelessWidget {
  const ItemPengiriman({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // efek bayangan agar lebih jelas
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        // Leading: Icon paket (Icons.local_shipping)
        leading: const Icon(
          Icons.local_shipping,
          color: Colors.blueGrey,
          size: 32,
        ),

        // Title: Nomor Resi
        title: const Text(
          "INV-2024001",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        // Subtitle: Alamat tujuan pengiriman
        subtitle: const Text(
          "Jl. Merdeka No. 10, Bandung",
          style: TextStyle(fontSize: 14),
        ),

        // Trailing: Status pengiriman (teks "Proses" warna biru)
        trailing: const Text(
          "Proses",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
