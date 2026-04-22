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
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
        title: Text(
          lesson.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                lesson.simpleExplanation,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  Chip(
                    avatar: const Icon(Icons.folder_open_outlined, size: 16),
                    label: Text(lesson.theme),
                  ),
                  Chip(
                    avatar: const Icon(Icons.bar_chart_outlined, size: 16),
                    label: Text(lesson.difficulty.label),
                  ),
                ],
              ),
            ],
          ),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
