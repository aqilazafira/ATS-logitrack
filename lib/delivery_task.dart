// Model class untuk data pengiriman (DeliveryTask)

class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;

  DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
  });

  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'],
      resi: json['resi'],
      penerima: json['penerima'],
      isDelivered: json['is_delivered'],
    );
  }
}
