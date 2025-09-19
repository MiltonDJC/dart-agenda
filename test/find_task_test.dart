import 'package:test/test.dart';
import 'package:dart_agenda/find_task.dart';

void main() {
  group('findTask', () {
    test(
      "Given a null value in the task name, when the task name is searched in the list, then returns null",
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskFounded = findTask(tasks, null);
        expect(taskFounded, isNull);
      },
    );
    test(
      "Given a empty value in the task name, when it's searching in the list, then returns null",
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskFounded = findTask(tasks, '');
        expect(taskFounded, isNull);
      },
    );
    test(
      "Given a spaces value, when the task name is only spaces, then returns null",
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskFounded = findTask(tasks, '   ');
        expect(taskFounded, isNull);
      },
    );
    test(
      "Given a task name, when is not found in the list, then returns null",
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskFounded = findTask(tasks, 'study maths');
        expect(taskFounded, isNull);
      },
    );
    test(
      "Given a task name, when the task name is in the list, then returns the task name",
      () {
        final List<String> tasks = ['flutter => pending'];
        final taskFounded = findTask(tasks, 'flutter');
        expect(taskFounded, 'flutter');
      },
    );
    test(
      "Given a task name, when the list has multiple tasks inside, then returns the task name",
      () {
        final List<String> tasks = [
          'biology => pending',
          'maths => pending',
          'flutter => pending',
        ];
        final taskFounded = findTask(tasks, 'flutter');
        expect(taskFounded, 'flutter');
      },
    );
  });
}
