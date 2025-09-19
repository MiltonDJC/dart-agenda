void studentWithHigherGrade(Map<String, double> calificaciones) {
  // List<double> onlyGrades = [];
  // String studentName = "";
  // for (var grade in calificaciones.values) {
  //   onlyGrades.add(grade);
  // }
  // onlyGrades.sort((a, b) => b.compareTo(a));
  // List<double> updatedList = onlyGrades;

  // for (var student in calificaciones.entries) {
  //   if (student.value == updatedList.first) {
  //     studentName = student.key;
  //   }
  // }
  // print("El estudiante con mayor calificación es: $studentName");

  var bestStudent = calificaciones.entries.reduce(
    (a, b) => a.value > b.value ? a : b,
  );
  print("El estudiante con mayor calificación es: ${bestStudent.key}");
}
