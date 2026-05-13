import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../domain/user.dart';
import '../domain/computer.dart';
import '../domain/warehouse.dart';
import '../domain/tariff.dart';

class ClubDatabase {
  final Database _sqlite;

  ClubDatabase(String filePath) : _sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  factory ClubDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'club.db');
    return ClubDatabase(filePath);
  }

  void _createTables() {
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id TEXT PRIMARY KEY,
        username TEXT NOT NULL,
        password TEXT NOT NULL,
        isAdmin INTEGER NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS computers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        specifications TEXT NOT NULL,
        isAvailable INTEGER NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS warehouse (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        price REAL NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS tariffs (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        pricePerHour REAL NOT NULL,
        maxHours INTEGER NOT NULL
      );
    ''');
  }

  void insertUser(User user) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO users(id,username,password,isAdmin) VALUES(?,?,?,?)',
      [user.id, user.username, user.password, user.isAdmin ? 1 : 0],
    );
  }

  List<User> getAllUsers() {
    final rows = _sqlite.select(
      'SELECT id,username,password,isAdmin FROM users',
    );
    return rows.map((row) => User.fromMap(row)).toList();
  }

  User? getUserById(String id) {
    final rows = _sqlite.select(
      'SELECT id,username,password,isAdmin FROM users WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  void updateUser(User user) {
    _sqlite.execute(
      'UPDATE users SET username=?, password=?, isAdmin=? WHERE id=?',
      [user.username, user.password, user.isAdmin ? 1 : 0, user.id],
    );
  }

  void deleteUser(String id) {
    _sqlite.execute('DELETE FROM users WHERE id=?', [id]);
  }

  void insertComputer(Computer computer) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO computers(id,name,specifications,isAvailable) VALUES(?,?,?,?)',
      [
        computer.id,
        computer.name,
        computer.specifications,
        computer.isAvailable ? 1 : 0,
      ],
    );
  }

  List<Computer> getAllComputers() {
    final rows = _sqlite.select(
      'SELECT id,name,specifications,isAvailable FROM computers',
    );
    return rows.map((row) => Computer.fromMap(row)).toList();
  }

  Computer? getComputerById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,specifications,isAvailable FROM computers WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Computer.fromMap(rows.first) : null;
  }

  void updateComputer(Computer computer) {
    _sqlite.execute(
      'UPDATE computers SET name=?, specifications=?, isAvailable=? WHERE id=?',
      [computer.name, computer.specifications, computer.isAvailable ? 1 : 0, computer.id],
    );
  }

  void deleteComputer(String id) {
    _sqlite.execute('DELETE FROM computers WHERE id=?', [id]);
  }

  void insertWarehouse(Warehouse item) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO warehouse(id,name,type,quantity,price) VALUES(?,?,?,?,?)',
      [item.id, item.name, item.type, item.quantity, item.price],
    );
  }

  List<Warehouse> getAllWarehouse() {
    final rows = _sqlite.select(
      'SELECT id,name,type,quantity,price FROM warehouse',
    );
    return rows.map((row) => Warehouse.fromMap(row)).toList();
  }

  Warehouse? getWarehouseById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,type,quantity,price FROM warehouse WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Warehouse.fromMap(rows.first) : null;
  }

  void updateWarehouse(Warehouse item) {
    _sqlite.execute(
      'UPDATE warehouse SET name=?, type=?, quantity=?, price=? WHERE id=?',
      [item.name, item.type, item.quantity, item.price, item.id],
    );
  }

  void deleteWarehouse(String id) {
    _sqlite.execute('DELETE FROM warehouse WHERE id=?', [id]);
  }

  void insertTariff(Tariff tariff) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO tariffs(id,name,pricePerHour,maxHours) VALUES(?,?,?,?)',
      [tariff.id, tariff.name, tariff.pricePerHour, tariff.maxHours],
    );
  }

  List<Tariff> getAllTariffs() {
    final rows = _sqlite.select(
      'SELECT id,name,pricePerHour,maxHours FROM tariffs',
    );
    return rows.map((row) => Tariff.fromMap(row)).toList();
  }

  Tariff? getTariffById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,pricePerHour,maxHours FROM tariffs WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Tariff.fromMap(rows.first) : null;
  }

  void updateTariff(Tariff tariff) {
    _sqlite.execute(
      'UPDATE tariffs SET name=?, pricePerHour=?, maxHours=? WHERE id=?',
      [tariff.name, tariff.pricePerHour, tariff.maxHours, tariff.id],
    );
  }

  void deleteTariff(String id) {
    _sqlite.execute('DELETE FROM tariffs WHERE id=?', [id]);
  }

  void close() {
    _sqlite.dispose();
  }
}
