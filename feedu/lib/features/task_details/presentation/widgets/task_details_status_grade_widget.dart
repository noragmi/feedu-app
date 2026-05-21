import 'package:feedu/core/extensions/string_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TaskDetailsStatusGradeWidget extends StatelessWidget {
  const TaskDetailsStatusGradeWidget({
    super.key,
    required this.status,
    this.feedback,
  });

  final String status;
  final String? feedback;

  @override
  Widget build(BuildContext context) {
    final color = status.toStatusColor(context);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
        child: Row(
          children: [
            // status badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(color: color, fontWeight: FontWeight.w700),
              ),
            ),
            const Gap(12),
            // optional feedback preview
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status', style: Theme.of(context).textTheme.bodySmall),
                  const Gap(4),
                  Text(
                    feedback ?? 'No feedback provided',
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
