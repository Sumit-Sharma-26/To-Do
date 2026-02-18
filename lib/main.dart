import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app.dart';
import 'data/mock/mock_config_api.dart';
import 'presentation/cubit/config_cubit.dart';
import 'presentation/bloc/todo_bloc.dart';
import 'presentation/bloc/todo_event.dart';
import 'domain/models/todo_item.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ConfigCubit()..loadFromJson(mockConfigJson)),
        BlocProvider(
          create: (_) => TodoBloc()
            ..add(
              TodoSeeded([
                const TodoItem(id: '1', title: 'Buy groceries', description: 'Milk, eggs, bread', isDone: false),
                const TodoItem(id: '2', title: 'Call client', description: 'Project status update', isDone: true),
                const TodoItem(id: '3', title: 'Workout', description: '30 min run', isDone: false),
              ]),
            ),
        ),
      ],
      child: const WhiteLabelTodoApp(),
    ),
  );
}