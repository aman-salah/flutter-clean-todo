import 'package:bloc/bloc.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/toggle_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final ToggleTodo toggleTodo;
  final DeleteTodo deleteTodo;

  TodoBloc({
    required this.getTodos,
    required this.addTodo,
    required this.toggleTodo,
    required this.deleteTodo,
  }) : super(const TodoState()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddItem>(_onAddTodo);
    on<ToggleItem>(_onToggleTodo);
    on<DeleteItem>(_onDeleteTodo);
  }

  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading));
    try {
      final todos = await getTodos();
      emit(state.copyWith(status: TodoStatus.success, todos: todos));
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onAddTodo(AddItem event, Emitter<TodoState> emit) async {
    try {
      await addTodo(event.todo);
      add(LoadTodos()); // Refresh list
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onToggleTodo(ToggleItem event, Emitter<TodoState> emit) async {
    try {
      await toggleTodo(event.todo);
      add(LoadTodos());
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDeleteTodo(DeleteItem event, Emitter<TodoState> emit) async {
    try {
      await deleteTodo(event.id);
      add(LoadTodos());
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
