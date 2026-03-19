import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../models/firebase_todo.dart';

class FirebaseTodoRepositoryImpl implements TodoRepository {
  final FirebaseFirestore firestore;

  FirebaseTodoRepositoryImpl(this.firestore);

  CollectionReference get _collection => firestore.collection('todos');

  @override
  Future<List<Todo>> getTodos() async {
    final snapshot = await _collection.get();
    return snapshot.docs.map((doc) {
      final model = FirebaseTodo.fromMap(
        doc.data() as Map<String, dynamic>,
        doc.id,
      );
      return model.toDomain();
    }).toList();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    final model = FirebaseTodo.fromDomain(todo);
    await _collection.doc(model.id).set(model.toMap());
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final model = FirebaseTodo.fromDomain(todo);
    await _collection.doc(model.id).update(model.toMap());
  }

  @override
  Future<void> deleteTodo(String id) async {
    await _collection.doc(id).delete();
  }
}
