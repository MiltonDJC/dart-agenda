import 'package:test/test.dart';
import 'package:dart_agenda/add_task.dart';

void main() {
  group('addTask', () {
    test(
      'Given an empty list, when a task is added, then task list length is incremented',
      () {
        final List<String> tasks = [];
        final tasksLength = tasks.length;
        addTask(tasks, 'flutter', 'pending');
        expect(tasks.length, tasksLength + 1);
        expect(tasks.isEmpty, isFalse);
      },
    );
    test(
      'Given an list with some tasks, when a task is added, then the task is added in the end',
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskName = 'study maths';
        final taskState = 'pending';
        final tasksLength = tasks.length;
        addTask(tasks, taskName, taskState);
        expect(tasks.length, tasksLength + 1);
        expect(tasks[tasks.length - 1], '$taskName => $taskState');
        expect(tasks[0], 'flutter => pending');
      },
    );
  });
}
