//import 'package:dart_application_1/dart_application_1.dart' as dart_application_1;
import 'dart:io';

void main(List<String> arguments) {
  /*  // print('Hello world: ${dart_application_1.calculate()}!');
  var name = 'Alejo Blanco';
  String profesion = 'Ing. Sistemas Computacionales';
  double peso = 80.5;
  var age = 70;
  int edadmenos = -10;
  age+= edadmenos;
  print('Hello, my name is $name and I am $age years old.\n\n');
  print('My profession is $profesion and my weight is $peso kg.\n\n');
  print('-------------------------------'); */
  // String greeting = 'Hello, my name is $nombre and I am $edad years old.';
  // print(greeting);
  //laEdad();
  laEdadCompleta();
}

void laEdad() {
  print('Introduce tu año de nacimiento:');
  String? input = stdin.readLineSync(); // string? indica que puede ser nulo
  int year = int.parse(input!); // el ! indica que no es nulo
  int currentYear = DateTime.now().year;
  int age = currentYear - year;
  print('Tu edad es: $age');
}

void laEdadCompleta() {
  print('Introduce tu fecha de nacimiento (dd/mm/yyyy):');
  String? input = stdin.readLineSync();
  if (input == null || input.isEmpty) {
    print('No se ingresó una fecha válida.');
    return;
  }
  List<String> partes = input.split('/');
  if (partes.length != 3) {
    print('Formato incorrecto. Usa dd/mm/yyyy.');
    return;
  }
  if (partes[0].length != 2 || partes[1].length != 2 || partes[2].length != 4) {
    print('Formato incorrecto. Usa dd/mm/yyyy.');
    return;
  }
  int dia = int.parse(partes[0]);
  int mes = int.parse(partes[1]);
  int ano = int.parse(partes[2]);
  if (dia < 1 || dia > 31 || mes < 1 || mes > 12 || ano < 1900) {
    print('Fecha inválida.');
    return;
  }
  int anobisiesto = (ano % 4 == 0 && ano % 100 != 0) || (ano % 400 == 0)
      ? 1
      : 0;
  print('Año bisiesto: $anobisiesto');
  List<int> diasMes = [
    31,
    28 + anobisiesto,
    31,
    30,
    31,
    30,
    31,
    31,
    30,
    31,
    30,
    31,
  ];
  if (dia > diasMes[mes - 1]) {
    print('Fecha inválida.');
    return;
  }
  DateTime nacimiento = DateTime(ano, mes, dia);
  DateTime hoy = DateTime.now();

  int edad = hoy.year - nacimiento.year;
  if (hoy.month < nacimiento.month ||
      (hoy.month == nacimiento.month && hoy.day < nacimiento.day)) {
    edad--;
  }
  print('Tu edad exacta es: $edad años');
}
