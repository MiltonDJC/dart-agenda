import 'package:dart_agenda/find_task.dart';
import 'package:dart_agenda/normalize.dart';

void changeTaskState(List<String> tasks, String taskName, String newTaskState) {
  final taskNameFound = findTask(tasks, taskName);
  for (var task in tasks) {
    if (taskNameFound == normalize(task.split(' => ')[0])) {
      if (normalize(newTaskState) != task.split(' => ')[1]) {
        tasks[tasks.indexOf(task)] = '$taskNameFound => $newTaskState';
        print('\nSuccessful change.\n');
        break;
      } else {
        print("\nThe task/event still be '${task.split(' => ')[1]}'\n");
        break;
      }
    }
  }
}
