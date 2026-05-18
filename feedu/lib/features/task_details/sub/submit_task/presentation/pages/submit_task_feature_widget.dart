import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/services/task_submission_handler.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:sizer/sizer.dart';

class SubmitTaskFeatureWidget extends HookWidget {
  const SubmitTaskFeatureWidget({
    super.key,
    required this.taskId,
    required this.onSubmittedSuccessfully,
  });
  final String taskId;
  final VoidCallback
  onSubmittedSuccessfully; // this is the same as void Function() but as a shortcut
  @override
  Widget build(BuildContext context) {
    final repoController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());
    return BlocProvider(
      create: (context) => SubmitTaskCubit(GetIt.I.get()),
      child: BlocConsumer<SubmitTaskCubit, SubmitTaskState>(
        listener: (context, state) {
          if (state is SubmitTaskSuccessState) {
            context.showSnackBar("Task submitted successfully ✅");
            onSubmittedSuccessfully();
          } else if (state is SubmitTaskErrorState) {
            context.showSnackBar(state.message, isError: true);
          }
        },
        builder: (context, state) {
          final isLoading = state is SubmitTaskLoadingState;

          return Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Submit Your Work',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Gap(1.sizeSH()),
                TextFormField(
                  controller: repoController,
                  enabled: !isLoading,
                  decoration: InputDecoration(
                    hintText: 'https://github.com/your-username/repo',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.link),
                  ),
                  validator: Validators.validateGithubUrl,
                ),
                Gap(1.5.sizeSH()),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: isLoading
                        ? null
                        : () => TaskSubmissionHandler.confirmAndSubmitTask(
                            context: context,
                            formKey: formKey,
                            taskId: taskId,
                            repoUrl: repoController.text,
                          ),
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                    ),
                    child: isLoading
                        ? Text("Submitting...")
                        : const Text('Submit Task'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
