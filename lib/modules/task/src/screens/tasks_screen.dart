import 'package:flutter/material.dart';
import 'package:mein_todo/modules/task/src/models/task.dart';
import 'package:mein_todo/shared/enums/task_cycle_type.dart';

class TasksScreen extends StatefulWidget {
  TasksScreen({super.key});

  List<Task> tasks = [
    Task(
      id: '1',
      title: 'Task 1',
      description: 'Description for Task 1',
      cycleType: TaskCycleType.once,
      isCompleted: false,
    ),
  ];

  @override
  _TasksScreenState createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tasks')),
      body: widget.tasks.isEmpty
          ? Center(child: Text('No tasks available'))
          : ListView.builder(
              itemCount: widget.tasks.length,
              itemBuilder: (context, index) {
                final task = widget.tasks[index];
                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  trailing: IconButton(
                    icon: Icon(
                      task.isCompleted
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                    onPressed: () {
                      setState(() {
                        task.isCompleted = !task.isCompleted;
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
