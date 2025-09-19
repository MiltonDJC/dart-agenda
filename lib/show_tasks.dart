import 'package:dart_agenda/format_tasks.dart';

void showTasks(List<String> tasks) {
  final formattedTasks = formatTasks(tasks);
  print('');
  for (var task in formattedTasks) {
    print(task);
  }
  print('');
}
