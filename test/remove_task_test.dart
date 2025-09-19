import 'package:test/test.dart';
import 'package:dart_agenda/remove_task.dart';

void main() {
  group('removeTask', () {
    test(
      "Given a list with one task, when the task is not found, then the list will not be modified",
      () {
        final List<String> tasks = ['flutter => pending'];
        final tasksLength = tasks.length;
        removeTask(tasks, "task doesn't exist");
        expect(tasks.length, tasksLength);
      },
    );
    test(
      'Given a list with one task, when the task name is empty, then the list will not be modified',
      () {
        final List<String> tasks = ['flutter => pending'];
        final tasksLength = tasks.length;
        removeTask(tasks, '');
        expect(tasks.length, tasksLength);
      },
    );
    test(
      'Given a list with one task, when the task is only spaces, then the list will not be modified',
      () {
        final List<String> tasks = ['flutter => pending'];
        final tasksLength = tasks.length;
        removeTask(tasks, '   ');
        expect(tasks.length, tasksLength);
      },
    );
    test(
      'Given a list with one task, when the task is removed, then the list becomes empty',
      () {
        final List<String> tasks = ['flutter => pending'];
        final tasksLength = tasks.length;
        removeTask(tasks, 'flutter');
        expect(tasks.length, tasksLength - 1);
        expect(tasks.contains('flutter => pending'), isFalse);
        expect(tasks.isEmpty, isTrue);
      },
    );
    test(
      'Given a list with some tasks, when a specific task is removed, then the list keeps the remaining tasks',
      () {
        final List<String> tasks = [
          'flutter => pending',
          'study maths => pending',
        ];
        final tasksLength = tasks.length;
        removeTask(tasks, 'flutter');
        expect(tasks.length, tasksLength - 1);
        expect(tasks.contains('flutter => pending'), isFalse);
        expect(tasks.isEmpty, isFalse);
      },
    );
  });
}
