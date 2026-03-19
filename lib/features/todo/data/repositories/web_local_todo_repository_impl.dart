import 'package:flutter_clean_todo/features/todo/domain/entities/todo.dart';
import 'package:flutter_clean_todo/features/todo/domain/repositories/todo_repository.dart';

/// An in-memory Local repository strictly used for Web preview
/// because Isar v3 dropped Web support. On iOS/Android/Windows,
/// the app will automatically route to the real Isar storage.
class WebLocalTodoRepositoryImpl implements TodoRepository {
  final List<Todo> _cache = [];

  @override
  Future<List<Todo>> getTodos() async {
    return List.unmodifiable(_cache);
  }

  @override
  Future<void> addTodo(Todo todo) async {
    _cache.add(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final index = _cache.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _cache[index] = todo;
    }
  }

  @override
  Future<void> deleteTodo(String id) async {
    _cache.removeWhere((t) => t.id == id);
  }
}
