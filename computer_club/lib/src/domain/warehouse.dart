import 'identity.dart';

class Warehouse implements Identity {
  @override
  final String id;
  final String name;
  final String type;
  final int quantity;
  final double price;

  const Warehouse({
    required this.id,
    required this.name,
    required this.type,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'type': type,
    'quantity': quantity,
    'price': price,
  };

  factory Warehouse.fromMap(Map<String, dynamic> map) {
    return Warehouse(
      id: map['id'] as String,
      name: map['name'] as String,
      type: map['type'] as String,
      quantity: _asInt(map['quantity']),
      price: _asDouble(map['price']),
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }

  @override
  String toString() =>
      '$name (${type == 'computer' ? 'компьютер' : 'еда'}) - кол-во: $quantity, цена: $price ₽';
}
