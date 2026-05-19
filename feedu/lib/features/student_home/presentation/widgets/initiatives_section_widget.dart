import 'package:feedu/features/student_home/presentation/widgets/initiative_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class InitiativesSectionWidget extends StatelessWidget {
  const InitiativesSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Initiatives & Programs 📚',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              'show all',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Colors.blue),
            ),
          ],
        ),
         Gap(1.5.h),
        InitiativeTileWidget(
          icon: Icons.school_outlined,
          iconColor: Colors.purple,
          title: 'Flutter Bootcamp',
          date: '18/01/2026 - 21/06/2026',
          status: 'Active',
          statusColor: Colors.green,
        ),
         Gap(1.h),
        InitiativeTileWidget(
          icon: Icons.computer_outlined,
          iconColor: Colors.green,
          title: 'AI Programming Bootcamp',
          date: '15/10/2025 - 15/12/2025',
          status: 'Completed',
          statusColor: Colors.blue,
        ),
         Gap(1.h),
        InitiativeTileWidget(
          icon: Icons.view_in_ar_outlined,
          iconColor: Colors.blue,
          title: '3D Modeling Program',
          date: '21/10/2025 - 10/11/2025',
          status: 'Rejected',
          statusColor: Colors.red,
        ),
         Gap(1.h),
        InitiativeTileWidget(
          icon: Icons.layers_outlined,
          iconColor: Colors.orange,
          title: 'Holberton Program',
          date: '08/07/2026 - 08/07/2027',
          status: 'Pending',
          statusColor: Colors.grey,
        ),
      ],
    );
  }
}
