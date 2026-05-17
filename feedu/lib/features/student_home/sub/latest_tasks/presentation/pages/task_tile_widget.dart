import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/common/models/status_info.dart';
import 'package:feedu/core/common/widgets/chip_widget.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/services/category_color_service.dart';
import 'package:feedu/core/services/status_service.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class TaskTileWidget extends StatelessWidget {
  const TaskTileWidget({super.key, required this.task});
  final TaskEntity task;

  @override
  Widget build(BuildContext context) {
    final statusInfo = StatusService.getStatusInfo(task.displayStatus);
    final statusLabel = statusInfo.label;
    final statusColor = statusInfo.color;
    final categoryColor = CategoryColorService.getColor(task.category);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        context.push(
          Routes.taskDetails,
          extra: task.id,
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
            ),
          ],
        ),
      ),
    );
  }
}
