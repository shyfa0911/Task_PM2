import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo.dart';
import '../providers/todo_provider.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;

  const TodoItem({Key? key, required this.todo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardColor = todo.isDone ? Colors.blue[50] : Colors.blue[200];

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: Checkbox(
          value: todo.isDone,
          activeColor: Colors.blue[700],
          onChanged: (_) {
            context.read<TodoProvider>().toggleDone(todo.id);
          },
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            fontSize: 18,
            decoration: todo.isDone ? TextDecoration.lineThrough : null,
            color: todo.isDone ? Colors.grey : Colors.blue[900],
          ),
        ),
        subtitle: Text(
          'Created: ${todo.createdAt.toLocal().toString().split('.')[0]}',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Hapus Catatan'),
                content: const Text('Yakin ingin menghapus catatan ini?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Batal'),
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<TodoProvider>().removeTodo(todo.id);
                      Navigator.of(ctx).pop();
                    },
                    child: const Text('Hapus'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
