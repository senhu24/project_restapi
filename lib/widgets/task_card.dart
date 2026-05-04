import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final Function(bool?) onToggle;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ), // BoxDecoration
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(14),
            ),
            child: Image.network(
              "https://picsum.photos/200",
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ), // ClipRRect
          Expanded(
            child: ListTile(
              onTap: onTap,
              title: Text(
                task.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  decoration: task.completed
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ), // Text
              subtitle: Text(
                task.completed ? "Selesai" : "Belum selesai",
                style: TextStyle(
                  color: task.completed ? Colors.green : Colors.orange,
                ),
              ), // Text
            ), // ListTile
          ), // Expanded
          Checkbox(
            value: task.completed,
            activeColor: Colors.deepPurple,
            onChanged: onToggle,
          ), // Checkbox
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: onDelete,
          ), // IconButton
        ],
      ), // Row
    ); // Container
  }
}