import 'package:flutter/material.dart';
import 'delivery_task.dart';
import 'api_service.dart';
import 'login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LogiTrack - Pengiriman',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
    );
  }
}

class ItemPengiriman extends StatelessWidget {
  final DeliveryTask task;
  const ItemPengiriman({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.local_shipping, color: Colors.blueGrey, size: 32),
        title: Text(task.resi, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(task.penerima, style: const TextStyle(fontSize: 14)),
        trailing: Text(
          task.isDelivered ? "Selesai" : "Proses",
          style: TextStyle(
            color: task.isDelivered ? Colors.green : Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ApiService _apiService = ApiService();
  late Future<List<DeliveryTask>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pengiriman'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<DeliveryTask>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Terjadi error: ${snapshot.error}'));
          }
          if (snapshot.hasData) {
            final data = snapshot.data!;
            if (data.isEmpty) {
              return const Center(child: Text('Tidak ada data pengiriman'));
            }
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return ItemPengiriman(task: data[index]);
              },
            );
          }
          return const Center(child: Text('Tidak ada data'));
        },
      ),
    );
  }
}
