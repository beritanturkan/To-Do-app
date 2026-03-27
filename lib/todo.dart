class Todo {
  final String id;
  String title;
  String? note;
  bool isCompleted;
  final DateTime createdAt;
  Priority priority;

  Todo({
    required this.id,
    required this.title,
    this.note,
    this.isCompleted = false,
    required this.createdAt,
    this.priority = Priority.medium,
  });
}

enum Priority { low, medium, high }
