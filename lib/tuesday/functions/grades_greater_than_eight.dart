void gradesGreaterThanEight(Map<String, double> calificaciones) {
  // final studentsGrades = calificaciones.values.where((grade) => grade > 8.0);
  // for (var studentGrade in studentsGrades) {
  //   print(studentGrade);
  // }
  for (var student in calificaciones.entries) {
    if (student.value > 8.0) {
      print("${student.key} - ${student.value}");
    }
  }
}
