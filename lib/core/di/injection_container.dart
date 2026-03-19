import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/todo/data/models/isar_todo.dart';
import '../../features/todo/data/repositories/firebase_todo_repository_impl.dart';
import '../../features/todo/data/repositories/isar_todo_repository_impl.dart';
import '../../features/todo/domain/repositories/todo_repository.dart';
import '../../features/todo/domain/usecases/add_todo.dart';
import '../../features/todo/domain/usecases/delete_todo.dart';
import '../../features/todo/domain/usecases/get_todos.dart';
import '../../features/todo/domain/usecases/toggle_todo.dart';
import '../../features/todo/presentation/bloc/todo_bloc.dart';

import '../../features/todo/data/repositories/web_local_todo_repository_impl.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // 1. External dependencies
  if (kIsWeb) {
    // Isar 3 lacks Web support, so we inject a Web-Memory-Store here seamlessly
    // to demonstrate the DI logic. Native platforms save securely in Isar.
    sl.registerLazySingleton<TodoRepository>(
      () => WebLocalTodoRepositoryImpl(),
      instanceName: 'local',
    );
  } else {
    final dir = await getApplicationDocumentsDirectory();
    final isar = await Isar.open([IsarTodoSchema], directory: dir.path);
    sl.registerLazySingleton(() => isar);

    sl.registerLazySingleton<TodoRepository>(
      () => IsarTodoRepositoryImpl(sl()),
      instanceName: 'local',
    );
  }

  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<TodoRepository>(
    () => FirebaseTodoRepositoryImpl(sl()),
    instanceName: 'remote',
  );

  // 3. Blocs
  // We register a Factory that accepts a string ('local' or 'remote')
  // and injects the corresponding repository into the UseCases on the fly.
  sl.registerFactoryParam<TodoBloc, String, void>((sourceName, _) {
    final repository = sl<TodoRepository>(instanceName: sourceName);

    return TodoBloc(
      getTodos: GetTodos(repository),
      addTodo: AddTodo(repository),
      toggleTodo: ToggleTodo(repository),
      deleteTodo: DeleteTodo(repository),
    );
  });
}
