import 'dart:io';

void agregarEstudiante(List<Map<String, dynamic>> estudiantes) {
  print('\n--- AGREGAR ESTUDIANTE ---');

  stdout.write('Nombre: ');
  String nombre = stdin.readLineSync() ?? '';

  if (nombre.isEmpty) {
    print('El nombre no puede estar vacío.');
    return;
  }

  stdout.write('Edad: ');
  int? edad = int.tryParse(stdin.readLineSync() ?? '');

  if (edad == null || edad <= 0) {
    print('Edad inválida.');
    return;
  }

  stdout.write('Nota 1: ');
  double? nota1 = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Nota 2: ');
  double? nota2 = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Nota 3: ');
  double? nota3 = double.tryParse(stdin.readLineSync() ?? '');

  if (nota1 == null || nota2 == null || nota3 == null || nota1 < 0 || nota1 > 5 || nota2 < 0 || nota2 > 5 || nota3 < 0 || nota3 > 5) {
    print('Las notas deben ser números entre 0 y 5.');
    return;
  }

  double promedio = (nota1 + nota2 + nota3) / 3;
  estudiantes.add({'nombre': nombre, 'edad': edad, 'nota1': nota1, 'nota2': nota2, 'nota3': nota3, 'promedio': promedio,});
  print('Estudiante agregado correctamente.');
}

void listarEstudiantes(List<Map<String, dynamic>> estudiantes) {
  print('\n--- LISTA DE ESTUDIANTES ---');

  if (estudiantes.isEmpty) {
    print('No hay estudiantes registrados.');
    return;
  }

  for (int i = 0; i < estudiantes.length; i++) {
    print('\nÍndice: $i');
    print('Nombre: ${estudiantes[i]['nombre']}');
    print('Edad: ${estudiantes[i]['edad']}');
    print('Nota 1: ${estudiantes[i]['nota1']}');
    print('Nota 2: ${estudiantes[i]['nota2']}');
    print('Nota 3: ${estudiantes[i]['nota3']}');
    print('Promedio: ${estudiantes[i]['promedio'].toStringAsFixed(2)}');
  }
}

void actualizarEstudiante(List<Map<String, dynamic>> estudiantes) {
  print('\n--- ACTUALIZAR ESTUDIANTE ---');

  if (estudiantes.isEmpty) {
    print('No hay estudiantes registrados.');
    return;
  }

  listarEstudiantes(estudiantes);

  stdout.write('\nIngrese el índice del estudiante: ');
  int? indice = int.tryParse(stdin.readLineSync() ?? '');

  if (indice == null || indice < 0 || indice >= estudiantes.length) {
    print('Índice inválido.');
    return;
  }

  print('\nPresione Enter para mantener el valor anterior.');

  stdout.write('Nombre (${estudiantes[indice]['nombre']}): ');
  String nombre = stdin.readLineSync() ?? '';

  if (nombre.isNotEmpty) {
    estudiantes[indice]['nombre'] = nombre;
  }

  stdout.write('Edad (${estudiantes[indice]['edad']}): ');
  String entradaEdad = stdin.readLineSync() ?? '';

  if (entradaEdad.isNotEmpty) {
    int? edad = int.tryParse(entradaEdad);

    if (edad != null && edad > 0) {
      estudiantes[indice]['edad'] = edad;
    } else {
      print('Edad inválida. Se mantiene la anterior.');
    }
  }

  stdout.write('Nota 1 (${estudiantes[indice]['nota1']}): ');
  String entradaNota1 = stdin.readLineSync() ?? '';

  if (entradaNota1.isNotEmpty) {
    double? nota = double.tryParse(entradaNota1);

    if (nota != null && nota >= 0 && nota <= 5) {
      estudiantes[indice]['nota1'] = nota;
    } else {
      print('Nota inválida. Se mantiene la anterior.');
    }
  }

  stdout.write('Nota 2 (${estudiantes[indice]['nota2']}): ');
  String entradaNota2 = stdin.readLineSync() ?? '';

  if (entradaNota2.isNotEmpty) {
    double? nota = double.tryParse(entradaNota2);

    if (nota != null && nota >= 0 && nota <= 5) {
      estudiantes[indice]['nota2'] = nota;
    } else {
      print('Nota inválida. Se mantiene la anterior.');
    }
  }

  stdout.write('Nota 3 (${estudiantes[indice]['nota3']}): ');
  String entradaNota3 = stdin.readLineSync() ?? '';

  if (entradaNota3.isNotEmpty) {
    double? nota = double.tryParse(entradaNota3);

    if (nota != null && nota >= 0 && nota <= 5) {
      estudiantes[indice]['nota3'] = nota;
    } else {
      print('Nota inválida. Se mantiene la anterior.');
    }
  }

  estudiantes[indice]['promedio'] = (estudiantes[indice]['nota1'] + estudiantes[indice]['nota2'] + estudiantes[indice]['nota3']) / 3;
  print('Estudiante actualizado correctamente.');
}

void eliminarEstudiante(List<Map<String, dynamic>> estudiantes) {
  print('\n--- ELIMINAR ESTUDIANTE ---');

  if (estudiantes.isEmpty) {
    print('No hay estudiantes registrados.');
    return;
  }

  listarEstudiantes(estudiantes);

  stdout.write('\nIngrese el índice del estudiante a eliminar: ');
  int? indice = int.tryParse(stdin.readLineSync() ?? '');

  if (indice == null || indice < 0 || indice >= estudiantes.length) {
    print('Índice inválido.');
    return;
  }

  estudiantes.removeAt(indice);

  print('Estudiante eliminado correctamente.');
}

void calcularPromedioGeneral(
  List<Map<String, dynamic>> estudiantes,) {
  print('\n--- PROMEDIO GENERAL DEL CURSO ---');

  if (estudiantes.isEmpty) {
    print('No hay estudiantes registrados.');
    return;
  }

  double suma = 0;

  Map<String, dynamic> mejor = estudiantes[0];
  Map<String, dynamic> menor = estudiantes[0];

  for (var estudiante in estudiantes) {
    suma += estudiante['promedio'];

    if (estudiante['promedio'] > mejor['promedio']) {
      mejor = estudiante;
    }

    if (estudiante['promedio'] < menor['promedio']) {
      menor = estudiante;
    }
  }

  double promedioGeneral = suma / estudiantes.length;

  print('Cantidad de estudiantes: ${estudiantes.length}');
  print('Promedio general: ${promedioGeneral.toStringAsFixed(2)}',);
  print('Mejor estudiante: ${mejor['nombre']} ' '- Promedio: ${mejor['promedio'].toStringAsFixed(2)}',);
  print('Menor promedio: ${menor['nombre']} ' '- Promedio: ${menor['promedio'].toStringAsFixed(2)}',);
}
