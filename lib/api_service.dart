import 'dart:convert';
import 'package:flutter_application_1/delivery_task.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String apiUrl = "https://jsonplaceholder.typicode.com/todos";

  Future<List<DeliveryTask>> fetchDeliveryTasks() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);

        // Mapping manual agar field sesuai dengan DeliveryTask
        List<DeliveryTask> tasks = body.map((dynamic item) {
          return DeliveryTask(
            id: item['id'] ?? 0,
            resi: "LOG-${item['id'] ?? 0}", // generate resi dari id
            penerima: item['title'] ?? "Penerima ${item['id'] ?? 0}", // gunakan title sebagai penerima
            isDelivered: item['completed'] ?? false, // gunakan completed sebagai isDelivered
          );
        }).toList();

        return tasks;
      } else {
        throw Exception('Gagal memuat data dari API');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
