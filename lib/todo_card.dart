import 'package:flutter/material.dart';
import '../todo.dart';
import '../app_theme.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TodoCard({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  Color get _priorityColor {
    switch (todo.priority) {
      case Priority.low:
        return AppTheme.lowPriority;
      case Priority.medium:
        return AppTheme.mediumPriority;
      case Priority.high:
        return AppTheme.highPriority;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(todo.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppTheme.highPriority.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete_outline_rounded,
            color: AppTheme.highPriority, size: 24),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: todo.isCompleted
                ? Colors.transparent
                : _priorityColor.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildCheckbox(),
                  const SizedBox(width: 14),
                  Expanded(child: _buildContent()),
                  const SizedBox(width: 10),
                  _buildPriorityDot(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: todo.isCompleted ? AppTheme.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: todo.isCompleted
                ? AppTheme.accent
                : AppTheme.textSecondary.withOpacity(0.4),
            width: 1.5,
          ),
        ),
        child: todo.isCompleted
            ? const Icon(Icons.check_rounded, color: AppTheme.bg, size: 16)
            : null,
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          todo.title,
          style: TextStyle(
            color: todo.isCompleted
                ? AppTheme.textSecondary
                : AppTheme.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            decorationColor: AppTheme.textSecondary,
          ),
        ),
        if (todo.note != null && todo.note!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            todo.note!,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildPriorityDot() {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: todo.isCompleted
            ? AppTheme.textSecondary.withOpacity(0.3)
            : _priorityColor,
        shape: BoxShape.circle,
      ),
    );
  }
}
