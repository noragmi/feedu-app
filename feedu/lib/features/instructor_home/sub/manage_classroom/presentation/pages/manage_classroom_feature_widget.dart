import 'package:feedu/core/common/widgets/icon_container_widget.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/instructor_home/presentation/widgets/quick_actions_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/presentation/cubit/manage_classroom_cubit.dart';
import 'package:go_router/go_router.dart';

class ManageClassroomFeatureWidget extends StatelessWidget {
  const ManageClassroomFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ManageClassroomCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<ManageClassroomCubit>();
          return InkWell(
            onTap: () => context.push(Routes.manageClassRoom),
            child: QuickActionsCardWidget(
              title: 'Classrooms',
              subTitle: 'Administer & track classrooms',
              iconWidget: IconContainerWidget(
                backgroundColor: 'C9F0FF',
                iconColor: '0065D0',
                icon: Icons.people_outlined,
              ),
            ),
          );
        },
      ),
    );
  }
}
