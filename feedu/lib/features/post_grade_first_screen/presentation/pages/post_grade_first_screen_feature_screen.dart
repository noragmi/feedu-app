import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/custom_initial_circle_avatar_widget.dart';
import 'package:feedu/core/common/widgets/empty_data_widget.dart';
import 'package:feedu/core/common/widgets/message_box_widget.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_cubit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class PostGradeFirstScreenFeatureScreen extends StatelessWidget {
  const PostGradeFirstScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PostGradeFirstScreenCubit>();
    const String emptyImage = 'assets/images/empty_students.png';//replace this later with a better one
    const String emptyTitle = 'No registered students';
    const String emptySubTitle =
        'There are no students registered for this bootcamp.';
    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Text("Post Grade", style: TextStyle(color: Colors.white)),
      ),
      body: BlocBuilder<PostGradeFirstScreenCubit, PostGradeFirstScreenState>(
        builder: (context, state) {
          return RefreshIndicator.adaptive(
            onRefresh: () => cubit.getEnrolledStudents(),
            child: Builder(
              builder: (context) {
                switch (state) {
                  case PostGradeFirstScreenLoadingState _:
                    return LoadingWidget();
                  case PostGradeFirstScreenErrorState _:
                    return ListView(
                      children: [
                        MessageBoxWidget(message: state.message, isError: true),
                      ],
                    );
                  case PostGradeFirstScreenLoadedState _:
                    if (state.enrolledStudents.isEmpty) {
                      return ListView(
                        children: [
                          EmptyDataWidget(
                            image: emptyImage,
                            title: emptyTitle,
                            subTitle: emptySubTitle,
                          ),
                        ],
                      );
                    } else {
                      return ListView.builder(
                        itemCount: state.enrolledStudents.length,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final student = state.enrolledStudents[index];
                          final initials = student.initials;
                          return Column(
                            
                            children: [
                              Gap(8),
                              InkWell(
                                onTap: () {
                                  context.push(
                                    Routes.postGradeSecondScreen,
                                    extra: student,
                                  );
                                },
                                child: Card(
                                  child: ListTile(
                                    leading: CustomInitialCircleAvatarWidget(
                                      size: 45,
                                      initials: initials,
                                      backgroundColor: Color(0xFFDCD9FF),
                                      textColor: Color(0xFF6B4EFF),
                                    ),
                                    title: Text(
                                      student.fullName,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),

                                    trailing: IconButton(
                                      onPressed: () {
                                        context.push(
                                          Routes.postGradeSecondScreen,
                                        );
                                      },
                                      icon: Icon(
                                        Icons.arrow_forward_ios_rounded,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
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
