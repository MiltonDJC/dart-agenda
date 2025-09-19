import 'dart:io';
import 'package:dart_agenda/find_task.dart';
import 'package:dart_agenda/is_null_or_empty.dart';
import 'package:dart_agenda/normalize.dart';
import 'package:dart_agenda/try_to_parse.dart';
import 'package:dart_agenda/add_task.dart';
import 'package:dart_agenda/show_tasks.dart';
import 'package:dart_agenda/change_task_state.dart';
import 'package:dart_agenda/remove_task.dart';

final List<String> tasks = [];

final String options = """
1. Agregar tarea.
2. Mostrar tareas.
3. Completar tarea.
4. Eliminar tarea.
5. Salir.
Opción: """;

void startApp() {
  bool appIsRunning = true;
  String? optionChoosed;
  String? taskName;
  String? taskState;

  while (appIsRunning) {
    stdout.write(options);
    optionChoosed = stdin.readLineSync();
    if (isNullOrEmpty(optionChoosed) && !tryToParse(optionChoosed!)) {
      print("\nType one of the above options. Try again.\n");
    } else {
      switch (int.parse(optionChoosed!.trim())) {
        case 1:
          stdout.write('\nTask/Event name: ');
          taskName = stdin.readLineSync();
          if (!isNullOrEmpty(taskName)) {
            stdout.write("\nType 'pending' or 'completed'.\n Task state: ");
            taskState = stdin.readLineSync();
            if (!isNullOrEmpty(taskState)) {
              taskName = normalize(taskName!);
              taskState = normalize(taskState!);
              addTask(tasks, taskName, taskState);
              print('\nTask/Event successfuly added\n');
            } else {
              print("\nTry again choosing between 'pending' or 'completed'\n");
              break;
            }
          } else {
            print('You have to write the task/event that you want to add.\n');
            break;
          }
          break;
        case 2:
          showTasks(tasks);
          break;
        case 3:
          stdout.write(
            "\nTask/Event name that you want to change it's state: ",
          );
          taskName = stdin.readLineSync();
          if (!isNullOrEmpty(taskName)) {
            taskName = normalize(taskName!);
            if (!isNullOrEmpty(findTask(tasks, taskName))) {
              print("\nType 'pending' or 'completed'\n");
              stdout.write('New State: ');
              taskState = stdin.readLineSync();
              if (!isNullOrEmpty(taskState)) {
                taskState = normalize(taskState!);
                if (taskState == 'completed' || taskState == 'pending') {
                  changeTaskState(tasks, taskName, taskState);
                }
              } else {
                print('\nUnsuccessful change. Try again.\n');
              }
            } else {
              print("\nTask/Event doesn't found. Try again.\n");
            }
          } else {
            print(
              '\nEnsure you are writting the correct task/event. Try again.\n',
            );
          }
          break;
        case 4:
          stdout.write(
            "\nWrite the name of the task/event you want to remove: ",
          );
          taskName = stdin.readLineSync();
          if (!isNullOrEmpty(taskName)) {
            taskName = findTask(tasks, taskName);
            removeTask(tasks, taskName!);
          } else {
            print('\nWrite the Task/Event that you want to remove.\n');
          }
          break;
        default:
          print("\nClosed app.\n");
          appIsRunning = false;
          break;
      }
    }
  }
}
