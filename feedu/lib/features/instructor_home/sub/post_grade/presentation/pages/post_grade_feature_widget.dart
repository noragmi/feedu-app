import 'package:feedu/core/common/widgets/icon_container_widget.dart';
import 'package:feedu/features/instructor_home/presentation/widgets/quick_actions_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/presentation/cubit/post_grade_cubit.dart';

class PostGradeFeatureWidget extends StatelessWidget {
  const PostGradeFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostGradeCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<PostGradeCubit>();
          return InkWell(
            child: QuickActionsCardWidget(
              title: 'Post Grade',
              subTitle: 'Grade submission',
              iconWidget: IconContainerWidget(
                backgroundColor: 'EBFFEE',
                iconColor: '198155',
                icon: Icons.check,
              ),
            ),
          );
        },
      ),
    );
  }
}
