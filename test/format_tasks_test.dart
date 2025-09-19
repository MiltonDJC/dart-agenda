import 'package:test/test.dart';
import 'package:dart_agenda/format_tasks.dart';

void main() {
  group('formatTasks', () {
    test(
      "Given an empty list, when it's printed, then the all tasks are displayed",
      () {
        final List<String> tasks = [];
        final formattedTasks = formatTasks(tasks);
        expect(formattedTasks, ['No tasks/events added yet.']);
      },
    );
    test(
      "Given an list with a task, when it's printed, then task is displayed",
      () {
        final List<String> tasks = ['flutter => pending'];
        final formattedTasks = formatTasks(tasks);
        expect(formattedTasks, ['1. flutter => pending']);
      },
    );
    test(
      "Given an list with multiple tasks, when it's printed, then tasks are displayed",
      () {
        final List<String> tasks = ['flutter => pending', 'maths => completed'];
        final formattedTasks = formatTasks(tasks);
        expect(formattedTasks, [
          '1. flutter => pending',
          '2. maths => completed',
        ]);
      },
    );
  });
}
