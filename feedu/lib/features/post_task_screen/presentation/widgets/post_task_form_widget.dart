import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/category_dropdown_widget.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/custom_text_field_widget.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/deadline_field_widget.dart';
import 'package:feedu/features/post_task_screen/presentation/widgets/field_section_widget.dart';
import 'package:flutter/material.dart';

class PostTaskFormWidget extends StatelessWidget {
  const PostTaskFormWidget({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.githubUrlController,
    required this.descriptionController,
    this.selectedCategory,
    required this.onCategoryChanged,
    this.selectedDeadline,
    required this.onDeadlineChanged,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController githubUrlController;
  final TextEditingController descriptionController;
  final TaskCategory? selectedCategory;
  final ValueChanged<TaskCategory>
  onCategoryChanged; //this is a shortcut for: void Function(TaskCategory? value)
  final DateTime? selectedDeadline;
  final ValueChanged<DateTime>
  onDeadlineChanged; //this is a shortcut for: void Function(DateTime value)
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              FieldSectionWidget(
                label: "Task Title",
                child: CustomTextFieldWidget(
                  controller: titleController,
                  hint: "e.g. GoRouter Advanced",
                  validator: (value) => Validators.validateRequired(
                    value,
                    fieldName: 'Task title',
                  ),
                ),
              ), //Here replace with regular text field widget
              FieldSectionWidget(
                label: "Category",
                child: CategoryDropdownWidget(
                  value: selectedCategory,
                  onChanged: onCategoryChanged,
                ),
              ), //Here replace with category dropdown menu widget
              FieldSectionWidget(
                label: "GitHub Link",
                child: CustomTextFieldWidget(
                  controller: githubUrlController,
                  hint: "https://classroom.github.com/a/M-j4IrXu",
                  keyboardType: .url,
                  validator: Validators.validateGithubUrl,
                ),
              ), //Here replace with regular text field widget
              FieldSectionWidget(
                label: "Due Date",
                child: DeadlineFieldWidget(
                  selectedDate: selectedDeadline,
                  onPick: onDeadlineChanged,
                ),
              ), //Here replace with date selector widget
              FieldSectionWidget(
                label: "Description",
                labelSuffix: "(Optional)",
                child: CustomTextFieldWidget(
                  controller: descriptionController,
                  hint: "This is the assignment for flutter bootcamp",
                  maxLines: 5,
                ),
              ), //Here replace with large text field widget
            ],
          ),
        ),
      ),
    );
  }
}
