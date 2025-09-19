import 'package:week_one_dart/tuesday/functions/multiply_function.dart';
import 'package:week_one_dart/tuesday/functions/filter_function.dart';
import 'package:week_one_dart/tuesday/functions/add_number_to_list.dart';
import 'package:week_one_dart/tuesday/functions/sort_to_descending_order.dart';
import 'package:week_one_dart/tuesday/functions/grades_greater_than_eight.dart';
import 'package:week_one_dart/tuesday/functions/average_grades.dart';
import 'package:week_one_dart/tuesday/functions/add_new_student.dart';
import 'package:week_one_dart/tuesday/functions/total_sum.dart';
import 'package:week_one_dart/tuesday/functions/student_with_higher_grade.dart';
import 'package:week_one_dart/tuesday/functions/combine.dart';

final List<int> numeros = [1, 2, 3, 4, 5];

Map<String, double> calificaciones = {"Ana": 8.5, "Luis": 7.0, "Carlos": 9.0};

final List<int> ages = [22, 23, 24, 25, 26];
final List<String> names = ["Alejandro", "Marcelo", "Ariel", "Juan", "Jose"];

void main() {
  /* Ejercicio 1 (Operaciones con Listas)*/
  multiplyFunction(numeros);
  filterFunction(numeros);
  addNumberToList(numeros, 6);
  sortToDescendingOrder(numeros);

  /* Ejercicio 2 (Operaciones con Map) */
  gradesGreaterThanEight(calificaciones);
  averageGrades(calificaciones);
  addNewStudent(calificaciones, "Marta", 8.0);

  /* Ejercicio 3 (Funciones) */
  print(totalSum(numeros));
  studentWithHigherGrade(calificaciones);

  /* Desafío adicional */
  combine(names, ages);
}
