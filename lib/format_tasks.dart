List<String> formatTasks(List<String> tasks) {
  if (tasks.isEmpty) return ['No tasks/events added yet.'];

  final formattedTasks = <String>[];
  for (var numberOfTask = 0; numberOfTask < tasks.length; numberOfTask++) {
    formattedTasks.add('${numberOfTask + 1}. ${tasks[numberOfTask]}');
  }
  return formattedTasks;
}
