import '../../domain/entities/todo.dart';

class FirebaseTodo {
  final String id;
  final String title;
  final bool isCompleted;

  FirebaseTodo({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  factory FirebaseTodo.fromMap(Map<String, dynamic> map, String docId) {
    return FirebaseTodo(
      id: docId,
      title: map['title'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'isCompleted': isCompleted};
  }

  Todo toDomain() {
    return Todo(id: id, title: title, isCompleted: isCompleted);
  }

  static FirebaseTodo fromDomain(Todo todo) {
    return FirebaseTodo(
      id: todo.id,
      title: todo.title,
      isCompleted: todo.isCompleted,
    );
  }
}
