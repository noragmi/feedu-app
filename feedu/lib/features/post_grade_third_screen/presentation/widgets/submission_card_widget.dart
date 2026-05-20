import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SubmissionCardWidget extends StatelessWidget {
  const SubmissionCardWidget({super.key, required this.submission});
  final SubmissionEntity submission;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Submission', style: Theme.of(context).textTheme.titleMedium),
        Gap(8),
        Card(
          child: ListTile(
            title: Text(submission.task?.title ?? 'Untitled task'),
            subtitle: Text(submission.task?.category.name ?? ''),
          ),
        ),
        Gap(16),
      ],
    );
  }
}
