import 'package:all_list/providers/task_provider.dart';
import 'package:all_list/screens/task_form_screen.dart';
import 'package:all_list/screens/task_list_screen.dart';
import 'package:all_list/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(
  MultiProvider(
    providers: [ChangeNotifierProvider(create: (_) => TaskProvider())],
    child: MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routes: {
        '/': (context) => const TaskListScreen(),
        '/add-task': (context) => const TaskFormScreen(),
      }/*,
      home: TaskListScreen(),*/
    );
  }
}
