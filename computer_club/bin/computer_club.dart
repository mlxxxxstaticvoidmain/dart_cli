import 'package:computer_club/computer_club.dart';

void main(List<String> arguments) {
  final db = ClubDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}
