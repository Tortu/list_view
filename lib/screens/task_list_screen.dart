//import 'package:all_list/screens/task_form_screen.dart';
import 'package:all_list/screens/task_form_screen.dart';
import 'package:all_list/widgets/elevation_button.dart';
import 'package:all_list/widgets/task_item.dart';
//import 'package:all_list/widgets/task_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:all_list/providers/task_provider.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Tareas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<TaskProvider>(
              builder: (context, taskProvider, child) {
                return Row(
                  children: [
                    FilterButton(
                      label: 'Todas',
                      isSelected: taskProvider.filter == TaskFilter.all,
                      onPress: () => taskProvider.setFilter(TaskFilter.all),
                    ),
                    const SizedBox(width: 10),
                    FilterButton(
                      label: 'Pendientes',
                      isSelected: taskProvider.filter == TaskFilter.pending,
                      onPress: () => taskProvider.setFilter(TaskFilter.pending),
                    ),
                    const SizedBox(width: 10),
                    FilterButton(
                      label: 'Completadas',
                      isSelected: taskProvider.filter == TaskFilter.completed,
                      onPress: () =>
                          taskProvider.setFilter(TaskFilter.completed),
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context, taskProvider, child) {
                final tasks = taskProvider.tasks;
                if (tasks.isEmpty) {
                  return Center(child: Text('No hay tareas'));
                }
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return TaskItem(task: tasks[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  TaskFormScreen(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                    const begin = Offset(0.0, 1.0);
                    const end = Offset.zero;
                    const curve = Curves.ease;
                    var tween = Tween(
                      begin: begin,
                      end: end,
                    ).chain(CurveTween(curve: curve));
                    var offsetAnimation = animation.drive(tween);
                    return SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    );
                  },
            ),
          );
        },
        label: Text('Añadir tarea'),
        icon: Icon(Icons.add),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
    );
  }
}
