import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_task/presentation/bloc/todo_bloc.dart';
import 'package:todo_task/presentation/bloc/todo_state.dart';

/// small widget to show todo filters as chips
class FilterChips extends StatelessWidget {
  final List<String> filters;
  final ValueChanged<String> onChanged;

  const FilterChips({
    super.key,
    required this.filters,
    required this.onChanged,
  });

  // convert raw key to readable label
  // ex: "active" -> "Active"
  String _labelFor(String key) {
    if (key.isEmpty) return key;
    final lower = key.toLowerCase();
    return lower[0].toUpperCase() + lower.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    // safety: if no filters provided, render nothing
    if (filters.isEmpty) return const SizedBox.shrink();

    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        // horizontal scroll so filters can grow in future
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((f) {
              final selected = state.activeFilter == f;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(_labelFor(f)),
                  selected: selected,
                  tooltip: "Filter: ${_labelFor(f)}",
                  onSelected: (_) => onChanged(f),
                  labelPadding:
                  const EdgeInsets.symmetric(horizontal: 10),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}