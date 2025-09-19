import 'package:test/test.dart';
import 'package:dart_agenda/change_task_state.dart';

void main() {
  group('changeTaskState', () {
    test(
      'Given a task name value and the task state value,when the task is founded, then the previous task state value is changed for the new state',
      () {
        final List<String> tasks = ['flutter => pending'];
        final String taskName = tasks[0].split(' => ')[0];
        final String newTaskState = 'completed';
        final tasksLength = tasks.length;
        changeTaskState(tasks, taskName, newTaskState);
        expect(tasks.length, tasksLength);
        expect(tasks.contains('$taskName => $newTaskState'), isTrue);
      },
    );
    test(
      'Given a task name value and the task state value,when the task is founded and the new task state is equal to the previous state, then the task state still being the same',
      () {
        final List<String> tasks = ['flutter => pending'];
        final String taskName = tasks[0].split(' => ')[0];
        final String newTaskState = 'pending';
        final tasksLength = tasks.length;
        changeTaskState(tasks, taskName, newTaskState);
        expect(tasks.length, tasksLength);
        expect(tasks[0].split(' => ')[1] == newTaskState, isTrue);
      },
    );
  });
}
