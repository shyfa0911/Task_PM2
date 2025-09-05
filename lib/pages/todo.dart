import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({Key? key}) : super(key: key);

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final navyBlue = Colors.blue[900];
  final _formKey = GlobalKey<FormState>();
  String _title = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      context.read<TodoProvider>().addTodo(_title);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final navyBlue = Colors.blue[900];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Catatan Baru'),
        backgroundColor: Colors.blue[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Judul Catatan',
                  labelStyle: TextStyle(color: navyBlue),
                  enabledBorder: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: navyBlue!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                style: TextStyle(color: navyBlue),
                onSaved: (value) {
                  _title = value!.trim();
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[100],
                ),
                onPressed: _submit,
                child: Text('Simpan',
                style: TextStyle (color: navyBlue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}