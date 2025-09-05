import 'package:flutter/material.dart';
import '../models/todo.dart';

class TodoProvider with ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  List<Todo> searchTodos(String query) {
    if (query.isEmpty) {
      return todos;
    }
    return _todos
        .where((todo) => todo.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  void addTodo(String title) {
    final newTodo = Todo(
      id: DateTime.now().toIso8601String(),
      title: title,
      createdAt: DateTime.now(),
    );
    _todos.add(newTodo);
    notifyListeners();
  }

  void toggleDone(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index].isDone = !_todos[index].isDone;
      notifyListeners();
    }
  }

  void removeTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}

