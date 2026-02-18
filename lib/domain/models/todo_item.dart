import 'package:equatable/equatable.dart';

class TodoItem extends Equatable {
  final String id;
  final String title;
  final String? description;
  final bool isDone;

  const TodoItem({
    required this.id,
    required this.title,
    this.description,
    required this.isDone,
  });

  TodoItem copyWith({
    String? title,
    String? description,
    bool? isDone,
  }) {
    return TodoItem(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isDone: isDone ?? this.isDone,
    );
  }

  @override
  List<Object?> get props => [id, title, description, isDone];
}