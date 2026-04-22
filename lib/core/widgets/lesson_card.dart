import 'package:flutter/material.dart';

import '../models/difficulty.dart';
import '../models/lesson.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({
    required this.lesson,
    required this.onTap,
    required this.trailing,
    super.key,
  });

  final Lesson lesson;
  final VoidCallback onTap;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          lesson.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              Chip(label: Text(lesson.theme)),
              Chip(label: Text(lesson.difficulty.label)),
            ],
          ),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
