import 'dart:io';

String readRequiredText(String label) {
  while (true) {
    stdout.write(label);
    final value = stdin.readLineSync()?.trim() ?? '';
    if (value.isEmpty) {
      stdout.writeln('Ошибка: поле не может быть пустым. Попробуйте снова.');
      continue;
    }
    return value;
  }
}

double readPositiveNumber(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    try {
      final value = double.parse(input.replaceAll(',', '.'));
      if (value <= 0) {
        stdout.writeln('Ошибка: число должно быть больше 0. Попробуйте снова.');
        continue;
      }
      return value;
    } catch (e) {
      stdout.writeln('Ошибка: введите корректное число. Попробуйте снова.');
    }
  }
}

int readPositiveInt(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    try {
      final value = int.parse(input);
      if (value <= 0) {
        stdout.writeln('Ошибка: число должно быть больше 0. Попробуйте снова.');
        continue;
      }
      return value;
    } catch (e) {
      stdout.writeln(
        'Ошибка: введите корректное целое число. Попробуйте снова.',
      );
    }
  }
}

bool readBool(String label) {
  while (true) {
    stdout.write('$label (y/n): ');
    final input = stdin.readLineSync()?.trim().toLowerCase() ?? '';
    if (input == 'y' || input == 'yes' || input == 'да') {
      return true;
    }
    if (input == 'n' || input == 'no' || input == 'нет') {
      return false;
    }
    stdout.writeln('Ошибка: введите y/n или да/нет. Попробуйте снова.');
  }
}
