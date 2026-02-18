import 'package:flutter/material.dart';

/// Bottom sheet used to add/edit a todo.
/// Only collects user input and sends it back via callback.
class AddEditTodoSheet extends StatefulWidget {
  final String title;
  final String? initialTitle;
  final String? initialDescription;
  final void Function(String title, String? description) onSave;

  const AddEditTodoSheet({
    super.key,
    required this.title,
    required this.onSave,
    this.initialTitle,
    this.initialDescription,
  });

  @override
  State<AddEditTodoSheet> createState() => _AddEditTodoSheetState();
}

class _AddEditTodoSheetState extends State<AddEditTodoSheet> {
  // controllers for text fields
  late final TextEditingController _titleC;
  late final TextEditingController _descC;

  // used to show simple validation error
  bool _showError = false;

  @override
  void initState() {
    super.initState();

    // prefill values when editing
    _titleC = TextEditingController(text: widget.initialTitle ?? '');
    _descC = TextEditingController(text: widget.initialDescription ?? '');
  }

  @override
  void dispose() {
    _titleC.dispose();
    _descC.dispose();
    super.dispose();
  }

  // validate input and return result
  void _submit() {
    final title = _titleC.text.trim();

    if (title.isEmpty) {
      setState(() => _showError = true);
      return;
    }

    final desc = _descC.text.trim();

    widget.onSave(title, desc.isEmpty ? null : desc);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // keyboard safe padding
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // sheet title
          Text(
            widget.title,
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 12),

          // title field (required)
          TextField(
            controller: _titleC,
            autofocus: true,
            decoration: InputDecoration(
              labelText: 'Title',
              border: const OutlineInputBorder(),
              errorText: _showError ? 'Title is required' : null,
            ),
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_showError) setState(() => _showError = false);
            },
          ),

          const SizedBox(height: 12),

          // description field (optional)
          TextField(
            controller: _descC,
            decoration: const InputDecoration(
              labelText: 'Description (optional)',
              border: OutlineInputBorder(),
            ),
            minLines: 2,
            maxLines: 4,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
          ),

          const SizedBox(height: 12),

          // save button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              child: const Text('Save'),
            ),
          ),

          const SizedBox(height: 6),

          // small UX hint
          Text(
            "Press Enter to save quickly",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}