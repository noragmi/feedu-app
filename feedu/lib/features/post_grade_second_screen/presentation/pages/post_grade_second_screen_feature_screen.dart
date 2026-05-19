import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/widgets/graded_list_tile_widget.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/widgets/ungraded_list_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_cubit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class PostGradeSecondScreenFeatureScreen extends StatelessWidget {
  const PostGradeSecondScreenFeatureScreen({super.key, required this.student});
  final ActiveStudentEntity student;
  @override
  Widget build(BuildContext context) {
    final _ = context.read<PostGradeSecondScreenCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Text(student.fullName, style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 8,
              mainAxisAlignment: .start,
              crossAxisAlignment: .start,
              children: [
                //In case there where no submissions(empty submissions list)

                /*  Center(
                  child: Text("There are no submissions to grade!"),
                ),
                  */
                //replace this with Nora's empty data custom widget
                // in case there was at least one submission for the student
                Text(
                  "Awaiting grade submissions",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                //check the condition if the list of submissions had zero un-graded display small empty data widget
                /* Text(
                  "There are no un-graded submissions",
                ), */
                //replace this with Nora's empty data custom widget
                Container(
                  padding: .all(6),
                  decoration: BoxDecoration(
                    borderRadius: .circular(12),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      UngradedListTileWidget(
                        taskName: 'Meet A Flora',
                        category: "Capstone 1",
                        durationInDays: 2,
                        onPressed: () {
                          context.push(Routes.postGradeThirdScreen);
                        },
                      ),
                    ],
                  ),
                ),
                Gap(10.sizeSW()),
                Text(
                  "Graded submissions",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                //check the condition if the list of submissions had zero graded display small empty data widget
                //replace this with Nora's empty data custom widget
                Container(
                  padding: .all(6),
                  decoration: BoxDecoration(
                    borderRadius: .circular(12),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      GradedListTileWidget(
                        taskName: "Meet A Flora",
                        grade: 95.0.round(),
                        category: "Capstone 1",
                        onPressed: () {
                          context.push(Routes.postGradeThirdScreen);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
