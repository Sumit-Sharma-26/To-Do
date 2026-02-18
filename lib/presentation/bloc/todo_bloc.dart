import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_task/domain/models/todo_item.dart';
import 'todo_event.dart';
import 'todo_state.dart';

/// handles all todo actions (add/edit/delete/filter/search)
class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState.initial()) {

    // seed initial data
    on<TodoSeeded>((event, emit) {
      emit(state.copyWith(all: event.items));
    });

    // add new todo
    on<TodoAdded>((event, emit) {
      final id = DateTime.now().microsecondsSinceEpoch.toString();

      final item = TodoItem(
        id: id,
        title: event.title.trim(),
        description: event.description?.trim().isEmpty == true
            ? null
            : event.description?.trim(),
        isDone: false,
      );

      emit(state.copyWith(all: [item, ...state.all]));
    });

    // edit existing todo
    on<TodoEdited>((event, emit) {
      final updated = state.all.map((t) {
        if (t.id == event.id) {
          return t.copyWith(
            title: event.title.trim(),
            description: event.description?.trim().isEmpty == true
                ? null
                : event.description?.trim(),
          );
        }
        return t;
      }).toList();

      emit(state.copyWith(all: updated));
    });

    // delete todo
    on<TodoDeleted>((event, emit) {
      emit(state.copyWith(
        all: state.all.where((t) => t.id != event.id).toList(),
      ));
    });

    // toggle done/undone
    on<TodoToggled>((event, emit) {
      final updated = state.all.map((t) {
        if (t.id == event.id) {
          return t.copyWith(isDone: !t.isDone);
        }
        return t;
      }).toList();

      emit(state.copyWith(all: updated));
    });

    // update search query
    on<TodoSearchChanged>((event, emit) {
      emit(state.copyWith(searchQuery: event.query));
    });

    // change active filter
    on<TodoFilterChanged>((event, emit) {
      emit(state.copyWith(activeFilter: event.filter));
    });

    // remove all completed tasks
    on<TodoClearCompleted>((event, emit) {
      emit(state.copyWith(
        all: state.all.where((t) => !t.isDone).toList(),
      ));
    });
  }
}