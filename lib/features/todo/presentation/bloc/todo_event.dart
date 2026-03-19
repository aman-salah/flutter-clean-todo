import 'package:equatable/equatable.dart';
import '../../domain/entities/todo.dart';

sealed class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object> get props => [];
}

final class LoadTodos extends TodoEvent {}

final class AddItem extends TodoEvent {
  final Todo todo;

  const AddItem(this.todo);

  @override
  List<Object> get props => [todo];
}

final class ToggleItem extends TodoEvent {
  final Todo todo;

  const ToggleItem(this.todo);

  @override
  List<Object> get props => [todo];
}

final class DeleteItem extends TodoEvent {
  final String id;

  const DeleteItem(this.id);

  @override
  List<Object> get props => [id];
}
