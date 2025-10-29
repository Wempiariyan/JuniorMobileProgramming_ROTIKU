class Order {
  final int? id;
  final String customerName;
  final int breadId;
  final double? latitude;
  final double? longitude;

  Order({
    this.id,
    required this.customerName,
    required this.breadId,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'breadId': breadId,
      'latitude': latitude ?? 0.0, // hindari null di DB
      'longitude': longitude ?? 0.0,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as int?,
      customerName: map['customerName']?.toString() ?? '',
      breadId: map['breadId'] is int
          ? map['breadId'] as int
          : int.tryParse(map['breadId'].toString()) ?? 0,
      latitude: map['latitude'] != null
          ? double.tryParse(map['latitude'].toString())
          : null,
      longitude: map['longitude'] != null
          ? double.tryParse(map['longitude'].toString())
          : null,
    );
  }
}
