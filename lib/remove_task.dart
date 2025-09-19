import 'package:dart_agenda/normalize.dart';

void removeTask(List<String> tasks, String taskToBeRemoved) {
  if (taskToBeRemoved.isNotEmpty) {
    for (var taskPosition = 0; taskPosition < tasks.length; taskPosition++) {
      if (normalize(tasks[taskPosition].split(' => ')[0]) ==
          normalize(taskToBeRemoved)) {
        tasks.removeAt(taskPosition);
        print('\nTask/Event successfully removed.\n');
        return;
      }
    }
  } else {
    print("\nTask/Event doesn't found.\n");
  }
}
