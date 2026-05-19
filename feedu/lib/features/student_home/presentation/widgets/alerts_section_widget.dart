import 'package:feedu/features/student_home/presentation/widgets/alert_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class AlertsSectionWidget extends StatelessWidget {
  const AlertsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Alerts ⚠️', style: Theme.of(context).textTheme.titleLarge),
            Text(
              'show all',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Colors.blue),
            ),
          ],
        ),
         Gap(1.5.h),
        AlertTileWidget(title: 'Absense Limit Reached'),
         Gap(1.h),
        AlertTileWidget(title: 'Performance Level Decreased'),
      ],
    );
  }
}
