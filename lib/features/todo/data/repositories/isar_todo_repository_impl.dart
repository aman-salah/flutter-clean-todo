import 'package:isar/isar.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../models/isar_todo.dart';

class IsarTodoRepositoryImpl implements TodoRepository {
  final Isar isar;

  IsarTodoRepositoryImpl(this.isar);

  @override
  Future<List<Todo>> getTodos() async {
    final isarTodos = await isar.isarTodos.where().findAll();
    return isarTodos.map((t) => t.toDomain()).toList();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    final isarTodo = IsarTodo.fromDomain(todo);
    await isar.writeTxn(() async {
      await isar.isarTodos.put(isarTodo);
    });
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final isarTodo = IsarTodo.fromDomain(todo);
    await isar.writeTxn(() async {
      await isar.isarTodos.put(isarTodo);
    });
  }

  @override
  Future<void> deleteTodo(String id) async {
    final hashedId = fastHash(id);
    await isar.writeTxn(() async {
      await isar.isarTodos.delete(hashedId);
    });
  }
}
