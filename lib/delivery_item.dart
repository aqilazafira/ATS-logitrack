import 'package:flutter/material.dart';

class DeliveryItem extends StatelessWidget {
  final String resi;
  final String alamat;
  final String status;

  const DeliveryItem({
    super.key,
    required this.resi,
    required this.alamat,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.local_shipping, color: Colors.blueGrey, size: 32),
        title: Text(
          resi,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          alamat,
          style: const TextStyle(fontSize: 14),
        ),
        trailing: Text(
          status,
          style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}