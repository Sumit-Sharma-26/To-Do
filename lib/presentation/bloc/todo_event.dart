import 'package:equatable/equatable.dart';
import 'package:todo_task/domain/models/todo_item.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();
  @override
  List<Object?> get props => [];
}

class TodoSeeded extends TodoEvent {
  final List<TodoItem> items;
  const TodoSeeded(this.items);

  @override
  List<Object?> get props => [items];
}

class TodoAdded extends TodoEvent {
  final String title;
  final String? description;
  const TodoAdded({required this.title, this.description});

  @override
  List<Object?> get props => [title, description];
}

class TodoEdited extends TodoEvent {
  final String id;
  final String title;
  final String? description;
  const TodoEdited({required this.id, required this.title, this.description});

  @override
  List<Object?> get props => [id, title, description];
}

class TodoDeleted extends TodoEvent {
  final String id;
  const TodoDeleted(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoToggled extends TodoEvent {
  final String id;
  const TodoToggled(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoSearchChanged extends TodoEvent {
  final String query;
  const TodoSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class TodoFilterChanged extends TodoEvent {
  final String filter;
  const TodoFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}

class TodoClearCompleted extends TodoEvent {}