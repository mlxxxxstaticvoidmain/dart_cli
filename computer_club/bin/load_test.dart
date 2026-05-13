import 'dart:io';
import 'package:computer_club/computer_club.dart';
import 'package:path/path.dart' as p;

void main() async {
  final dbPath = p.join(Directory.current.path, 'test_load.db');
  final dbFile = File(dbPath);
  if (dbFile.existsSync()) dbFile.deleteSync();

  final db = ClubDatabase(dbPath);
  try {
    print('Нагрузочное тестирование БД (100 записей)');

    final addStart = DateTime.now();
    for (int i = 0; i < 100; i++) {
      db.insertUser(
        User(
          id: 'user_$i',
          username: 'User $i',
          password: 'pass_$i',
          isAdmin: i % 10 == 0,
        ),
      );
    }
    print(
      'Добавление 100 пользователей: ${DateTime.now().difference(addStart).inMilliseconds} мс',
    );

    final readStart = DateTime.now();
    final users = db.getAllUsers();
    print(
      'Чтение ${users.length} пользователей: ${DateTime.now().difference(readStart).inMilliseconds} мс',
    );

    print('\nМногократное чтение (10 итераций):');
    final durations = <int>[];
    for (int i = 0; i < 10; i++) {
      final start = DateTime.now();
      db.getAllUsers();
      durations.add(DateTime.now().difference(start).inMicroseconds);
    }

    durations.sort();
    print(
      '  Среднее время: ${durations.reduce((a, b) => a + b) / durations.length} мкс',
    );
    print('  Мин: ${durations.first} мкс');
    print('  Макс: ${durations.last} мкс');
    print('\nТест завершен');
  } finally {
    db.close();
    if (dbFile.existsSync()) {
      dbFile.deleteSync();
      print('БД удалена');
    }
  }
}
