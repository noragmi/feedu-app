import 'package:feedu/features/student_home/presentation/widgets/task_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class TasksSectionWidget extends StatelessWidget {
  const TasksSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tasks 📋', style: Theme.of(context).textTheme.titleLarge),
            Text(
              'show all',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Colors.blue),
            ),
          ],
        ),
        Gap(1.5.h),
        TaskTileWidget(
          category: 'Lab',
          categoryColor: Colors.blue,
          title: 'Bloc Pattern in class Lab',
          status: 'Submitted',
          statusColor: Colors.green,
        ),
        Gap(1.h),
        TaskTileWidget(
          category: 'Weekend Project',
          categoryColor: Colors.orange,
          title: 'Bloc Pattern in class Lab',
          status: 'In Progress',
          statusColor: Colors.grey,
        ),
        Gap(1.h),
        TaskTileWidget(
          category: 'Capstone 1',
          categoryColor: Colors.red,
          title: 'Bloc Pattern in class Lab',
          status: 'Missed',
          statusColor: Colors.red,
        ),
      ],
    );
  }
}
