import 'identity.dart';

class User implements Identity {
  @override
  final String id;
  final String username;
  final String password;
  final bool isAdmin;

  const User({
    required this.id,
    required this.username,
    required this.password,
    required this.isAdmin,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'password': password,
    'isAdmin': isAdmin ? 1 : 0,
  };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      username: map['username'] as String,
      password: map['password'] as String,
      isAdmin: (map['isAdmin'] as int) == 1,
    );
  }

  @override
  String toString() => '$username (${isAdmin ? "админ" : "пользователь"})';
}
