import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/message_box_widget.dart';
import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_state.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/widgets/grade_form_widget.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/widgets/submission_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class PostGradeThirdScreenFeatureScreen extends HookWidget {
  const PostGradeThirdScreenFeatureScreen({
    super.key,
    required this.submission,
    required this.student,
  });

  final SubmissionEntity submission;
  final ActiveStudentEntity student;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PostGradeThirdScreenCubit>();
    final formKey = useMemoized(() => GlobalKey<FormState>());
    // Pre-fill controllers from the existing grade if already graded
    final existingGrade = submission.grade;
    final gradeController = useTextEditingController(
      text: existingGrade?.gradeTask.toString() ?? '',
    );
    final feedbackController = useTextEditingController(
      text: existingGrade?.feedback ?? '',
    );
    final gradeStatus = useState<String>(
      existingGrade?.statusGrade ?? 'Accepted',
    );
    final showFeedback = useState<bool>(existingGrade?.feedback != null);
    return BlocConsumer<PostGradeThirdScreenCubit, PostGradeThirdScreenState>(
      listener: (context, state) {
        if (state is PostGradeThirdScreenSuccessState) {
          context.showSnackBar("Grade saved successfully ✅");
        } else if (state is PostGradeThirdScreenErrorState) {
          context.showSnackBar(state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is PostGradeThirdScreenLoadingState;
        Future<void> onSubmit() async {
          if (formKey.currentState == null) {
            return;
          }
          if (!formKey.currentState!.validate()) {
            return;
          }
          final gradeValue = int.parse(gradeController.text.trim());
          final feedback = feedbackController.text.trim().isEmpty
              ? null
              : feedbackController.text.trim();
          if (submission.grade != null) {
            cubit.updateGradeMethod(
              gradeId: submission.grade!.id,
              gradeTask: gradeValue,
              statusGrade: gradeStatus.value,
              feedback: feedback,
            );
          } else {
            cubit.submitGradeMethod(
              taskId: submission.taskId,
              studentId: submission.studentId,
              gradeTask: gradeValue,
              statusGrade: gradeStatus.value,
              feedback: feedback,
            );
          }
          context.pop();
        }

        return Scaffold(
          appBar: CustomAppBarWidget(
            isStudent: false,
            canNavigateBack: true,
            content: Column(
              children: [
                Text("Grade Task", style: TextStyle(color: Colors.white)),
                Text(
                  "${student.fullName} • ${submission.task!.title} • ${submission.task!.category.name}",
                  style: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: AbsorbPointer(
              absorbing: isLoading,
              child: Padding(
                padding: .all(8),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 16,
                    children: [
                      if (state is PostGradeThirdScreenErrorState) ...[
                        //to show the error message box on top of the form
                        MessageBoxWidget(message: state.message, isError: true),
                        Gap(12),
                      ],
                      SubmissionCardWidget(submission: submission),
                      GradeFormWidget(
                        formKey: formKey,
                        gradeController: gradeController,
                        feedbackController: feedbackController,
                        statusValue: gradeStatus.value,
                        onStatusChanged: (v) => gradeStatus.value = v,
                        showFeedback: showFeedback.value,
                        onToggleFeedback: (v) => showFeedback.value = v,
                        isLoading: isLoading,
                        onCancel: () => context.pop(),
                        onSubmit: () async => await onSubmit(),
                      ),
                      Gap(12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
