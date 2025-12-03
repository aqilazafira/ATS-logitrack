// Model class untuk data pengiriman (DeliveryTask)

class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;

  // Constructor
  DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
  });

  // Factory method untuk parsing JSON
  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'],
      resi: json['resi'],
      penerima: json['penerima'],
      isDelivered: json['is_delivered'],
    );
  }

  // (Opsional) Method untuk mengubah objek ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'resi': resi,
      'penerima': penerima,
      'is_delivered': isDelivered,
    };
  }
}
