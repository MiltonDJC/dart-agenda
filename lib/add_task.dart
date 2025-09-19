import 'package:dart_agenda/normalize.dart';

void addTask(List<String> tasks, String taskName, String taskState) {
  final taskNameFormatted = normalize(taskName);
  final taskStateFormatted = normalize(taskState);

  if (taskStateFormatted == 'pending' || taskStateFormatted == 'completed') {
    tasks.add('$taskNameFormatted => $taskStateFormatted');
  }
}
