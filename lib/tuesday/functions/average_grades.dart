void averageGrades(Map<String, double> calificaciones) {
  // double totalGrades = 0.0;
  // for (var grade in calificaciones.values) {
  //   totalGrades += grade;
  // }
  // final average = totalGrades / calificaciones.values.length;
  // print(average);
  final average = calificaciones.values.reduce(
    (a, b) => (a + b) / calificaciones.values.length,
  );
  print(average);
}
