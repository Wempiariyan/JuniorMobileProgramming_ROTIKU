class Bread {
  final int? id;
  final String name;
  final int price;

  Bread({this.id, required this.name, required this.price});

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'price': price};
  }

  factory Bread.fromMap(Map<String, dynamic> map) {
    return Bread(id: map['id'], name: map['name'], price: map['price']);
  }
}
