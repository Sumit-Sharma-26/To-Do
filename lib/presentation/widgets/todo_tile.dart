import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo_task/domain/models/todo_item.dart';

/// single todo item tile with swipe actions
class TodoTile extends StatelessWidget {
  final TodoItem item;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TodoTile({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Slidable(
      // key helps Flutter track item animations correctly
      key: ValueKey(item.id),

      // swipe right → edit
      startActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => onEdit(),
            icon: Icons.edit,
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            label: 'Edit',
          ),
        ],
      ),

      // swipe left → delete
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => onDelete(),
            icon: Icons.delete,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            label: 'Delete',
          ),
        ],
      ),

      // fade completed tasks slightly
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: item.isDone ? 0.6 : 1,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                color: Colors.black.withOpacity(0.05),
                offset: const Offset(0, 6),
              )
            ],
          ),
          child: ListTile(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

            // checkbox toggles done state
            leading: Checkbox(
              value: item.isDone,
              onChanged: (_) => onToggle(),
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),

            // title with strike-through animation when done
            title: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: theme.textTheme.titleMedium!.copyWith(
                decoration:
                item.isDone ? TextDecoration.lineThrough : null,
                fontWeight: FontWeight.w600,
              ),
              child: Text(item.title),
            ),

            // optional description
            subtitle: item.description == null
                ? null
                : Text(
              item.description!,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ),
      ),
    );
  }
}