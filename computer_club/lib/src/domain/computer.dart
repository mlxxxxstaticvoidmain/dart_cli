import 'identity.dart';

class Computer implements Identity {
  @override
  final String id;
  final String name;
  final String specifications;
  final bool isAvailable;

  const Computer({
    required this.id,
    required this.name,
    required this.specifications,
    required this.isAvailable,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'specifications': specifications,
    'isAvailable': isAvailable ? 1 : 0,
  };

  factory Computer.fromMap(Map<String, dynamic> map) {
    return Computer(
      id: map['id'] as String,
      name: map['name'] as String,
      specifications: map['specifications'] as String,
      isAvailable: (map['isAvailable'] as int) == 1,
    );
  }

  @override
  String toString() =>
      '$name - $specifications (${isAvailable ? "доступен" : "занят"})';
}
