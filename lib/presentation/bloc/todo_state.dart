import 'package:equatable/equatable.dart';
import 'package:todo_task/domain/models/todo_item.dart';

class TodoState extends Equatable {
  final List<TodoItem> all;
  final String searchQuery;
  final String activeFilter;

  const TodoState({
    required this.all,
    required this.searchQuery,
    required this.activeFilter,
  });

  factory TodoState.initial() => const TodoState(
    all: [],
    searchQuery: '',
    activeFilter: 'all',
  );

  TodoState copyWith({
    List<TodoItem>? all,
    String? searchQuery,
    String? activeFilter,
  }) {
    return TodoState(
      all: all ?? this.all,
      searchQuery: searchQuery ?? this.searchQuery,
      activeFilter: activeFilter ?? this.activeFilter,
    );
  }

  List<TodoItem> get visible {
    Iterable<TodoItem> items = all;

    if (activeFilter == 'active') {
      items = items.where((t) => !t.isDone);
    } else if (activeFilter == 'completed') {
      items = items.where((t) => t.isDone);
    }

    final q = searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      items = items.where((t) {
        final title = t.title.toLowerCase();
        final desc = (t.description ?? '').toLowerCase();
        return title.contains(q) || desc.contains(q);
      });
    }

    return items.toList();
  }

  @override
  List<Object?> get props => [all, searchQuery, activeFilter];
}