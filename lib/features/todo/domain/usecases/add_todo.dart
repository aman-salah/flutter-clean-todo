import '../entities/todo.dart';
import '../repositories/todo_repository.dart';

class AddTodo {
  final TodoRepository repository;

  AddTodo(this.repository);

  Future<void> call(Todo todo) async {
    if (todo.title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }
    await repository.addTodo(todo);
  }
}
