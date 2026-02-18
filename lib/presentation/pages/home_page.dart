import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'; // used to detect scroll direction
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:todo_task/presentation/cubit/config_cubit.dart';
import 'package:todo_task/presentation/cubit/config_state.dart';
import 'package:todo_task/presentation/bloc/todo_bloc.dart';
import 'package:todo_task/presentation/bloc/todo_event.dart';
import 'package:todo_task/presentation/bloc/todo_state.dart';
import 'package:todo_task/presentation/widgets/add_edit_todo_sheet.dart';
import 'package:todo_task/presentation/widgets/todo_tile.dart';
import 'package:todo_task/presentation/widgets/filter_chips.dart';
import 'package:todo_task/presentation/widgets/dynamic_buttons_bar.dart';

/// Main home screen
/// UI is driven by config + todo bloc state
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // controller for search field
  final _searchController = TextEditingController();

  // scroll controller to hide/show FAB while scrolling
  final _scrollController = ScrollController();

  bool _fabVisible = true;

  @override
  void initState() {
    super.initState();

    // hide FAB when scrolling down, show when scrolling up
    _scrollController.addListener(() {
      final dir = _scrollController.position.userScrollDirection;
      final next = dir != ScrollDirection.reverse;

      if (next != _fabVisible) {
        setState(() => _fabVisible = next);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // open sheet to add new task
  void _openAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => AddEditTodoSheet(
        title: 'Add To-Do',
        onSave: (title, desc) =>
            context.read<TodoBloc>().add(TodoAdded(title: title, description: desc)),
      ),
    );
  }

  // open sheet to edit existing task
  void _openEditSheet(BuildContext context, dynamic todo) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => AddEditTodoSheet(
        title: 'Edit To-Do',
        initialTitle: todo.title,
        initialDescription: todo.description,
        onSave: (title, desc) =>
            context.read<TodoBloc>().add(TodoEdited(id: todo.id, title: title, description: desc)),
      ),
    );
  }

  // simple reusable card wrapper (search + filters section)
  Widget _card(BuildContext context, {required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            color: Colors.black.withOpacity(0.06),
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant.withOpacity(0.45),
        ),
      ),
      child: child,
    );
  }

  // helper to show cherry toast
  void _showToast(BuildContext context, CherryToast toast) {
    toast.show(context);
  }

  @override
  Widget build(BuildContext context) {
    // config drives UI (white-label ready)
    return BlocBuilder<ConfigCubit, ConfigState>(
      builder: (context, configState) {
        final cfg = configState.config!;
        final comps = cfg.components;

        return Scaffold(
          // floating action menu
          floatingActionButton: comps.showAddButton
              ? AnimatedSlide(
            duration: const Duration(milliseconds: 200),
            offset: _fabVisible ? Offset.zero : const Offset(0, 2),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: _fabVisible ? 1 : 0,
              child: SpeedDial(
                child: const Icon(Icons.add),
                activeChild: const Icon(Icons.close),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                overlayOpacity: 0.3,
                spacing: 12,
                children: [
                  SpeedDialChild(
                    child: const Icon(Icons.task_alt),
                    label: "Add task",
                    onTap: () => _openAddSheet(context),
                  ),
                  SpeedDialChild(
                    child: const Icon(Icons.cleaning_services),
                    label: "Clear completed",
                    onTap: () {
                      context.read<TodoBloc>().add(TodoClearCompleted());
                      _showToast(
                        context,
                        CherryToast.success(
                          title: const Text('Done!'),
                          description: const Text('Completed tasks cleared'),
                        ),
                      );
                    },
                  ),
                  SpeedDialChild(
                    child: const Icon(Icons.help_outline),
                    label: "Help",
                    onTap: () {
                      _showToast(
                        context,
                        CherryToast.info(
                          title: const Text('Tip'),
                          description: const Text('Swipe tasks to edit/delete'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          )
              : null,

          body: SafeArea(
            child: CustomScrollView(
              controller: _scrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                // header + stats
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 120,
                  elevation: 0,
                  title: Text(cfg.appName),
                  actions: [
                    IconButton.filledTonal(
                      icon: const Icon(Icons.brightness_6),
                      tooltip: "Switch theme",
                      onPressed: () =>
                          context.read<ConfigCubit>().toggleTheme(),
                    ),
                    const SizedBox(width: 8),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 60, 16, 12),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: BlocBuilder<TodoBloc, TodoState>(
                          builder: (context, state) {
                            final total = state.all.length;
                            final done =
                                state.all.where((e) => e.isDone).length;
                            final pending = total - done;

                            return Text(
                              "$pending pending • $done completed",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),

                // search
                if (comps.showSearchBar)
                  SliverToBoxAdapter(
                    child: _card(
                      context,
                      child: Row(
                        children: [
                          const Icon(Icons.search),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              decoration: const InputDecoration(
                                hintText: "Search tasks...",
                                border: InputBorder.none,
                              ),
                              onChanged: (v) => context
                                  .read<TodoBloc>()
                                  .add(TodoSearchChanged(v)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // filters
                if (comps.showFilters)
                  SliverToBoxAdapter(
                    child: _card(
                      context,
                      child: FilterChips(
                        filters: cfg.filters,
                        onChanged: (f) => context
                            .read<TodoBloc>()
                            .add(TodoFilterChanged(f)),
                      ),
                    ),
                  ),

                // todo list
                BlocBuilder<TodoBloc, TodoState>(
                  builder: (context, state) {
                    final items = state.visible;

                    if (items.isEmpty) {
                      return const SliverFillRemaining(
                        child: Center(child: Text("No tasks found")),
                      );
                    }

                    return SliverPadding(
                      padding:
                      const EdgeInsets.fromLTRB(12, 8, 12, 110),
                      sliver: SliverList.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(height: 10),
                        itemBuilder: (context, i) {
                          final t = items[i];
                          return TodoTile(
                            item: t,
                            onToggle: () => context
                                .read<TodoBloc>()
                                .add(TodoToggled(t.id)),
                            onDelete: () => context
                                .read<TodoBloc>()
                                .add(TodoDeleted(t.id)),
                            onEdit: () => _openEditSheet(context, t),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}