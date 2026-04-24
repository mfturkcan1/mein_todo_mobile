import 'package:mein_todo/shared/enums/task_cycle_type.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final TaskCycleType cycleType;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.cycleType,
    this.isCompleted = false,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskCycleType? cycleType,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      cycleType: cycleType ?? this.cycleType,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
