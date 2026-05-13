import 'dart:io';

import '../data/club_database.dart';
import '../domain/user.dart';
import '../domain/computer.dart';
import '../domain/warehouse.dart';
import '../domain/tariff.dart';
import 'input_helper.dart';

void runMenu(ClubDatabase db) {
  while (true) {
    stdout.writeln('--- Компьютерный клуб ---');
    stdout.writeln('1 - список пользователей');
    stdout.writeln('2 - добавить пользователя');
    stdout.writeln('3 - удалить пользователя по id');
    stdout.writeln('4 - список компьютеров');
    stdout.writeln('5 - добавить компьютер');
    stdout.writeln('6 - удалить компьютер по id');
    stdout.writeln('7 - список товаров на складе');
    stdout.writeln('8 - добавить товар на склад');
    stdout.writeln('9 - удалить товар со склада по id');
    stdout.writeln('10 - список тарифов');
    stdout.writeln('11 - добавить тариф');
    stdout.writeln('12 - удалить тариф по id');
    stdout.writeln('13 - показать всё из базы');
    stdout.writeln('0 - выход');
    stdout.write('Выберите пункт: ');

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printUsers(db);
        break;
      case '2':
        _addUser(db);
        break;
      case '3':
        _deleteUser(db);
        break;
      case '4':
        _printComputers(db);
        break;
      case '5':
        _addComputer(db);
        break;
      case '6':
        _deleteComputer(db);
        break;
      case '7':
        _printWarehouse(db);
        break;
      case '8':
        _addWarehouse(db);
        break;
      case '9':
        _deleteWarehouse(db);
        break;
      case '10':
        _printTariffs(db);
        break;
      case '11':
        _addTariff(db);
        break;
      case '12':
        _deleteTariff(db);
        break;
      case '13':
        _printAllFromDb(db);
        break;
      case '0':
        stdout.writeln('До свидания.');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _printUsers(ClubDatabase db) {
  final list = db.getAllUsers();
  if (list.isEmpty) {
    stdout.writeln('Пользователей нет.');
    return;
  }
  for (final u in list) {
    stdout.writeln('id: ${u.id} | ${u.username} | ${u.isAdmin ? "админ" : "пользователь"}');
  }
}

void _addUser(ClubDatabase db) {
  final id = readRequiredText('id пользователя: ');
  final username = readRequiredText('имя пользователя: ');
  final password = readRequiredText('пароль: ');
  final isAdmin = readBool('является администратором');

  db.insertUser(User(id: id, username: username, password: password, isAdmin: isAdmin));
  stdout.writeln('Пользователь сохранён.');
}

void _deleteUser(ClubDatabase db) {
  final id = readRequiredText('id пользователя для удаления: ');
  db.deleteUser(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printComputers(ClubDatabase db) {
  final list = db.getAllComputers();
  if (list.isEmpty) {
    stdout.writeln('Компьютеров нет.');
    return;
  }
  for (final c in list) {
    stdout.writeln('id: ${c.id} | ${c.name} | ${c.specifications} | ${c.isAvailable ? "доступен" : "занят"}');
  }
}

void _addComputer(ClubDatabase db) {
  final id = readRequiredText('id компьютера: ');
  final name = readRequiredText('название: ');
  final specifications = readRequiredText('характеристики: ');
  final isAvailable = readBool('доступен');

  db.insertComputer(Computer(
    id: id,
    name: name,
    specifications: specifications,
    isAvailable: isAvailable,
  ));
  stdout.writeln('Компьютер сохранён.');
}

void _deleteComputer(ClubDatabase db) {
  final id = readRequiredText('id компьютера для удаления: ');
  db.deleteComputer(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printWarehouse(ClubDatabase db) {
  final list = db.getAllWarehouse();
  if (list.isEmpty) {
    stdout.writeln('Товаров на складе нет.');
    return;
  }
  for (final w in list) {
    stdout.writeln('id: ${w.id} | ${w.name} | ${w.type == "computer" ? "компьютер" : "еда"} | кол-во: ${w.quantity} | цена: ${w.price} ₽');
  }
}

void _addWarehouse(ClubDatabase db) {
  final id = readRequiredText('id товара: ');
  final name = readRequiredText('название: ');
  stdout.write('тип (computer/food): ');
  final type = stdin.readLineSync()?.trim() ?? '';
  final quantity = readPositiveInt('количество: ');
  final price = readPositiveNumber('цена: ');

  db.insertWarehouse(Warehouse(
    id: id,
    name: name,
    type: type,
    quantity: quantity,
    price: price,
  ));
  stdout.writeln('Товар сохранён.');
}

void _deleteWarehouse(ClubDatabase db) {
  final id = readRequiredText('id товара для удаления: ');
  db.deleteWarehouse(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printTariffs(ClubDatabase db) {
  final list = db.getAllTariffs();
  if (list.isEmpty) {
    stdout.writeln('Тарифов нет.');
    return;
  }
  for (final t in list) {
    stdout.writeln('id: ${t.id} | ${t.name} | ${t.pricePerHour} ₽/час | макс: ${t.maxHours} ч');
  }
}

void _addTariff(ClubDatabase db) {
  final id = readRequiredText('id тарифа: ');
  final name = readRequiredText('название: ');
  final pricePerHour = readPositiveNumber('цена за час: ');
  final maxHours = readPositiveInt('максимальное количество часов: ');

  db.insertTariff(Tariff(
    id: id,
    name: name,
    pricePerHour: pricePerHour,
    maxHours: maxHours,
  ));
  stdout.writeln('Тариф сохранён.');
}

void _deleteTariff(ClubDatabase db) {
  final id = readRequiredText('id тарифа для удаления: ');
  db.deleteTariff(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printAllFromDb(ClubDatabase db) {
  stdout.writeln('Пользователи');
  _printUsers(db);
  stdout.writeln(' Компьютеры');
  _printComputers(db);
  stdout.writeln(' Склад');
  _printWarehouse(db);
  stdout.writeln(' Тарифы');
  _printTariffs(db);
}
