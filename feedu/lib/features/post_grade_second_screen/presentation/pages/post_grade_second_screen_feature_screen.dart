import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/empty_data_widget.dart';
import 'package:feedu/core/common/widgets/message_box_widget.dart';
import 'package:feedu/core/extensions/date_extensions.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_state.dart';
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
    final cubit = context.read<PostGradeSecondScreenCubit>()
      ..getSubmissionsForStudent(studentId: student.id);
    const String emptyImage =
        'assets/images/empty_students.png'; //replace this later with a better one
    const String emptyTitle = 'No submissions';
    String emptySubTitle = '${student.fullName} has no submissions yet.';
    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Text(student.fullName, style: TextStyle(color: Colors.white)),
      ),
      body: BlocBuilder<PostGradeSecondScreenCubit, PostGradeSecondScreenState>(
        builder: (context, state) {
          return RefreshIndicator.adaptive(
            onRefresh: () =>
                cubit.getSubmissionsForStudent(studentId: student.id),
            child: Builder(
              builder: (context) {
                switch (state) {
                  case PostGradeSecondScreenLoadingState _:
                    return LoadingWidget();
                  case PostGradeSecondScreenErrorState _:
                    return MessageBoxWidget(
                      message: state.message,
                      isError: true,
                    );
                  case PostGradeSecondScreenLoadedState _:
                    if (state.submissions.isEmpty) {
                      return ListView(
                        children: [
                          EmptyDataWidget(
                            image: emptyImage,
                            title: emptyTitle,
                            subTitle: emptySubTitle,
                          ),
                        ],
                      );
                    }
                    final awaiting = state.submissions
                        .where((submission) => submission.grade == null)
                        .toList();
                    final graded = state.submissions
                        .where((submission) => submission.grade != null)
                        .toList();
                    return ListView(
                      padding: .all(16),
                      physics: AlwaysScrollableScrollPhysics(),
                      children: [
                        Text(
                          "Awaiting grade submissions",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Gap(8),
                        Container(
                          padding: .all(6),
                          decoration: BoxDecoration(
                            borderRadius: .circular(12),
                            border: Border.all(color: Colors.black26),
                          ),
                          child: awaiting.isEmpty
                              ? Padding(
                                  padding: .all(8.0),
                                  child: EmptyDataWidget(
                                    image: emptyImage,
                                    title: 'No ungraded submissions',
                                    subTitle:
                                        'There are no submissions awaiting grading.',
                                  ),
                                )
                              : ListView.separated(
                                  separatorBuilder: (_, _) => Gap(1.sizeSH()),
                                  itemCount: awaiting.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final submission = awaiting[index];
                                    return UngradedListTileWidget(
                                      taskName:
                                          submission.task?.title ??
                                          'Untitled task',
                                      category:
                                          submission.task?.category.name ??
                                          'Other',
                                      durationInDays: (submission.task?.deadline
                                          .daysFromNowAbs())!,
                                      onPressed: () {
                                        context.push(
                                          Routes.postGradeThirdScreen,
                                          extra: [student, submission],
                                        ); //pass the student and submission to the next page
                                      },
                                    );
                                  },
                                ),
                        ),
                        Gap(10.sizeSW()),
                        Text(
                          "Graded submissions",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Gap(8),
                        Container(
                          padding: .all(6),
                          decoration: BoxDecoration(
                            borderRadius: .circular(12),
                            border: Border.all(color: Colors.black26),
                          ),
                          child: graded.isEmpty
                              ? Padding(
                                  padding: .all(8.0),
                                  child: EmptyDataWidget(
                                    image: emptyImage,
                                    title: 'No graded submissions',
                                    subTitle:
                                        'There are no graded submissions yet.',
                                  ),
                                )
                              : ListView.separated(
                                  separatorBuilder: (_, _) => Gap(1.sizeSH()),
                                  itemCount: awaiting.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final submission = graded[index];
                                    return GradedListTileWidget(
                                      taskName:
                                          submission.task?.title ??
                                          'Untitled task',
                                      grade: (submission.grade?.gradeTask ?? 0)
                                          .round(),
                                      category:
                                          submission.task?.category.name ??
                                          'Other',
                                      onPressed: () {
                                        context.push(
                                          Routes.postGradeThirdScreen,
                                          extra: [student, submission],
                                        ); //pass the student and submission to the next page
                                      },
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  default:
                    return SizedBox.shrink();
                }
              },
            ),
          );
        },
      ),
    );
  }
}
