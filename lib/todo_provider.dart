import 'package:flutter/foundation.dart';
import '../todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  List<Todo> get activeTodos =>
      _todos.where((t) => !t.isCompleted).toList();

  List<Todo> get completedTodos =>
      _todos.where((t) => t.isCompleted).toList();

  int get activeCount => activeTodos.length;

  void addTodo(String title, {String? note, Priority priority = Priority.medium}) {
    _todos.insert(
      0,
      Todo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        note: note,
        priority: priority,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      _todos[index].isCompleted = !_todos[index].isCompleted;
      notifyListeners();
    }
  }

  void deleteTodo(String id) {
    _todos.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void clearCompleted() {
    _todos.removeWhere((t) => t.isCompleted);
    notifyListeners();
  }
}
