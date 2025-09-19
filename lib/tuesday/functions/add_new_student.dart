void addNewStudent(
  Map<String, double> calificaciones,
  String studentName,
  double studentGrade,
) {
  // final Map<String, double> studentToAdd = {studentName: studentGrade};
  // calificaciones.addAll(studentToAdd);
  calificaciones[studentName] = studentGrade;
}
