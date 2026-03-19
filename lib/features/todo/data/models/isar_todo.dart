import 'package:isar/isar.dart';
import '../../domain/entities/todo.dart';

part 'isar_todo.g.dart';

@collection
class IsarTodo {
  Id get isarId => fastHash(id);

  late String id;
  late String title;
  late bool isCompleted;

  // Converts Isar model to Domain model
  Todo toDomain() {
    return Todo(id: id, title: title, isCompleted: isCompleted);
  }

  // Creates Isar model from Domain model
  static IsarTodo fromDomain(Todo todo) {
    return IsarTodo()
      ..id = todo.id
      ..title = todo.title
      ..isCompleted = todo.isCompleted;
  }
}

/// FNV-1a 64bit hash algorithm optimized for Dart Strings
int fastHash(String string) {
  var hash = 0x811c9dc5;

  var i = 0;
  while (i < string.length) {
    final codeUnit = string.codeUnitAt(i++);
    hash ^= codeUnit >> 8;
    hash *= 0x01000193;
    hash ^= codeUnit & 0xFF;
    hash *= 0x01000193;
  }

  return hash;
}
