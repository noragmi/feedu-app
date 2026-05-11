import 'package:feedu/core/common/widgets/cancel_button_widget.dart';
import 'package:feedu/core/common/widgets/confirmation_button_widget.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/post_task_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_cubit.dart';
import 'package:go_router/go_router.dart';

class PostTaskScreenFeatureScreen extends StatelessWidget {
  const PostTaskScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<PostTaskScreenCubit>();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Column(
          children: [
            Text("Post New Task", style: TextStyle(color: Colors.white)),
            Text(
              "This task will be Sent to all students automatically",
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 16,
          children: [
            PostTaskFormWidget(formKey: formKey),
            Row(
              mainAxisAlignment: .center,
              spacing: 16,
              children: [
                CancelButtonWidget(
                  buttonLabel: "Cancel",
                  isStudent: false,
                  onPressed: () => context.pop(),
                ),
                ConfirmationButtonWidget(
                  buttonLabel: "Post Task",
                  isStudent: false,
                  onPressed: context.pop,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
