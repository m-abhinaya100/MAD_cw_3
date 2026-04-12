import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_service.dart';

/// One task row: completion, title, delete, expandable subtasks.
class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.service,
    required this.onConfirmDeleteTask,
  });

  final Task task;
  final TaskService service;
  final Future<void> Function(Task task) onConfirmDeleteTask;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  final TextEditingController _subtaskController = TextEditingController();

  @override
  void dispose() {
    _subtaskController.dispose();
    super.dispose();
  }

  Future<void> _addSubtask() async {
    final text = _subtaskController.text.trim();
    if (text.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Subtask title cannot be empty.')),
        );
      }
      return;
    }
    await widget.service.addSubtask(widget.task.id, text);
    if (mounted) {
      setState(() => _subtaskController.clear());
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ExpansionTile(
        key: PageStorageKey(task.id),
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => widget.service.toggleComplete(task),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration:
                task.isCompleted ? TextDecoration.lineThrough : null,
            color: task.isCompleted
                ? Theme.of(context).colorScheme.onSurfaceVariant
                : null,
          ),
        ),
        subtitle: task.subtasks.isEmpty
            ? null
            : Text('${task.subtasks.length} subtask(s)'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Delete task',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => widget.onConfirmDeleteTask(task),
            ),
          ],
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        children: [
          ...task.subtasks.map((m) {
            final id = m['id'] as String? ?? '';
            final title = m['title'] as String? ?? '';
            final done = m['isCompleted'] as bool? ?? false;
            return ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Checkbox(
                value: done,
                onChanged: (_) => widget.service.toggleSubtaskComplete(
                  task.id,
                  id,
                  done,
                ),
              ),
              title: Text(
                title,
                style: TextStyle(
                  decoration:
                      done ? TextDecoration.lineThrough : null,
                ),
              ),
              trailing: IconButton(
                tooltip: 'Remove subtask',
                icon: const Icon(Icons.close, size: 20),
                onPressed: () =>
                    widget.service.removeSubtask(task.id, id),
              ),
            );
          }),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _subtaskController,
                  decoration: const InputDecoration(
                    hintText: 'New subtask…',
                    isDense: true,
                  ),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _addSubtask(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: _addSubtask,
                child: const Text('Add'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
