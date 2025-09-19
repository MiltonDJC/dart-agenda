import 'package:dart_agenda/is_null_or_empty.dart';
import 'package:dart_agenda/normalize.dart';

String? findTask(List<String> tasks, String? taskName) {
  if (!isNullOrEmpty(taskName)) {
    final taskToBeFound = normalize(taskName!);
    for (var task in tasks) {
      if (taskToBeFound == normalize(task.split(' => ')[0])) {
        return taskToBeFound;
      }
    }
  }
  return null;
}
