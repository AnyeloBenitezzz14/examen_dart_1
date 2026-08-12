import 'dart:io';
import 'estudiantes.dart';

void main() {
  List<Map<String, dynamic>> estudiantes = [];

  bool continuar = true;

  while (continuar) {
    print('\n===== SISTEMA DE ESTUDIANTES =====');
    print('1. Agregar estudiante');
    print('2. Listar estudiantes');
    print('3. Actualizar estudiante');
    print('4. Eliminar estudiante');
    print('5. Calcular promedio general');
    print('6. Salir');

    stdout.write('Seleccione una opción: ');
    String opcion = stdin.readLineSync() ?? '';

    switch (opcion) {
      case '1':
        agregarEstudiante(estudiantes);
        break;

      case '2':
        listarEstudiantes(estudiantes);
        break;

      case '3':
        actualizarEstudiante(estudiantes);
        break;

      case '4':
        eliminarEstudiante(estudiantes);
        break;

      case '5':
        calcularPromedioGeneral(estudiantes);
        break;

      case '6':
        print('Programa finalizado.');
        continuar = false;
        break;

      default:
        print('Opción inválida.');
    }
  }
}
