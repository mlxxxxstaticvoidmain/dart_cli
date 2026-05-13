import 'identity.dart';

class Tariff implements Identity {
  @override
  final String id;
  final String name;
  final double pricePerHour;
  final int maxHours;

  const Tariff({
    required this.id,
    required this.name,
    required this.pricePerHour,
    required this.maxHours,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'pricePerHour': pricePerHour,
        'maxHours': maxHours,
      };

  factory Tariff.fromMap(Map<String, dynamic> map) {
    return Tariff(
      id: map['id'] as String,
      name: map['name'] as String,
      pricePerHour: _asDouble(map['pricePerHour']),
      maxHours: _asInt(map['maxHours']),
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
  String toString() => '$name - $pricePerHour ₽/час (макс: $maxHours ч)';
}
