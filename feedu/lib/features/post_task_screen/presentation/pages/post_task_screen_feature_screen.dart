import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/common/widgets/cancel_button_widget.dart';
import 'package:feedu/core/common/widgets/confirmation_button_widget.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_state.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/post_task_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class PostTaskScreenFeatureScreen extends HookWidget {
  const PostTaskScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PostTaskScreenCubit>();
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final titleController = useTextEditingController();
    final githubUrlController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final selectedCategory = useState<TaskCategory?>(TaskCategory.dailyLab);
    final selectedDeadline = useState<DateTime?>(null);
    return BlocConsumer<PostTaskScreenCubit, PostTaskScreenState>(
      listener: (context, state) {
        if (state is PostTaskScreenSuccessState) {
          context.showSnackBar("Task posted successfully ✅");
          context.pop();
        } else if (state is PostTaskScreenErrorState) {
          context.showSnackBar(state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is PostTaskScreenLoadingState;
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
          body: SafeArea(
            child: AbsorbPointer(
              absorbing: isLoading,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 16,
                    children: [
                      PostTaskFormWidget(
                        formKey: formKey,
                        titleController: titleController,
                        githubUrlController: githubUrlController,
                        descriptionController: descriptionController,
                        selectedCategory: selectedCategory.value,
                        selectedDeadline: selectedDeadline.value,
                        onCategoryChanged: (updatedCategory) =>
                            selectedCategory.value =
                                updatedCategory, //This is just like what Fahad did in the talabat app in Ramadan but as a shortcut
                        onDeadlineChanged: (updatedDeadline) =>
                            selectedDeadline.value =
                                updatedDeadline, //This is just like what Fahad did in the talabat app in Ramadan but as a shortcut
                      ),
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
                            buttonLabel: isLoading ? "Posting..." : "Post Task",
                            isStudent: false,
                            onPressed: () {
                              if (!formKey.currentState!.validate()) return;
                              cubit.postTaskMethod(
                                title: titleController.text,
                                category: selectedCategory.value!,
                                githubUrl: githubUrlController.text,
                                deadline: selectedDeadline.value!,
                                description: descriptionController.text,
                              );
                            },
                          ),
                        ],
                      ),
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
