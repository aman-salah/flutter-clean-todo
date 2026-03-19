import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../../domain/entities/todo.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';
import '../widgets/todo_item.dart';

class TodosPage extends StatelessWidget {
  final String sourceName; // 'local' or 'remote'

  const TodosPage({super.key, required this.sourceName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TodoBloc>(param1: sourceName)..add(LoadTodos()),
      child: _TodosView(sourceName: sourceName),
    );
  }
}

class _TodosView extends StatelessWidget {
  final String sourceName;

  const _TodosView({required this.sourceName});

  @override
  Widget build(BuildContext context) {
    final title = sourceName == 'local'
        ? 'Local Todos (Isar)'
        : 'Cloud Todos (Firebase)';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state.status == TodoStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == TodoStatus.failure) {
            return Center(child: Text('Error: ${state.errorMessage}'));
          } else if (state.status == TodoStatus.success) {
            if (state.todos.isEmpty) {
              return const Center(child: Text('No Todos found.'));
            }
            return ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                return TodoItem(todo: state.todos[index]);
              },
            );
          }
          return const Center(child: Text('Add a task to get started'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final bloc = context.read<TodoBloc>();
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('New Todo'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Enter title...'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  final newTodo = Todo(
                    id: DateTime.now().millisecondsSinceEpoch
                        .toString(), // Quick random id
                    title: controller.text.trim(),
                  );
                  bloc.add(AddItem(newTodo));
                }
                Navigator.of(ctx).pop();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
