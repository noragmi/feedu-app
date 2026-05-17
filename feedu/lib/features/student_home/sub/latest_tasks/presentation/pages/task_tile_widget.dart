import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/common/models/status_info.dart';
import 'package:feedu/core/common/widgets/chip_widget.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class TaskTileWidget extends StatelessWidget {
  const TaskTileWidget({super.key, required this.task});
  final TaskEntity task;

  @override
  Widget build(BuildContext context) {
    final statusInfo = _statusInfo(task.displayStatus);
    final statusLabel = statusInfo.label;
    final statusColor = statusInfo.color;
    final categoryColor = _categoryColor(task.category);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        context.push(
          Routes.taskDetails,
        ); //pass the id of the task here in the extra
      },
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: kElevationToShadow[2],
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 2.sizeSW(),
                vertical: 0.5.sizeSH(),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  ChipWidget(label: task.category.name, color: categoryColor),
                  Gap(0.8.sizeSH()),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          task.title,
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Gap(2.w),
                      ChipWidget(label: statusLabel, color: statusColor),
                    ],
                  ),
                ],
              ),

              /* Text(
                category,
                style: TextStyle(
                  color: categoryColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Gap(0.8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 2.w,
                    vertical: 0.5.h,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ), */
            ),
          ],
        ),
      ),
    );
  }

  //This method configures the status chip appearance
  StatusInfo _statusInfo(SubmissionStatus status) {
    switch (status) {
      case SubmissionStatus.notAccepted:
        return StatusInfo('New', Colors.grey);
      case SubmissionStatus.accepted:
        return StatusInfo('Accepted', Colors.blue);
      case SubmissionStatus.submitted:
        return StatusInfo('Submitted', Colors.green);
      case SubmissionStatus.missed:
        return StatusInfo('Missed', Colors.red);
    }
  }

  //This method returns the appropriate category color
  Color _categoryColor(TaskCategory category) {
    return switch (category) {
      TaskCategory.dailyLab => Colors.blue,
      TaskCategory.weekendProject => Colors.orange,
      TaskCategory.assignment => Colors.purple,
      TaskCategory.capstone => Colors.red,
      TaskCategory.finalProject => Colors.deepOrange,
      TaskCategory.exam => Colors.indigo,
    };
  }
}
