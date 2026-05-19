import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_state.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/widgets/bootcamp_text_field_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/widgets/date_field_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/widgets/form_label_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ClassroomFormWidget extends HookWidget {
  final ManageClassRoomCubit parentCubit;
  final ClassroomEntity? existingClassroom;

  const ClassroomFormWidget({
    super.key,
    required this.parentCubit,
    this.existingClassroom,
  });

  @override
  Widget build(BuildContext context) {
    final isEdit = existingClassroom != null;

    // Theme-aware colors.
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final nameController = useTextEditingController(
      text: existingClassroom?.name ?? '',
    );
    final descriptionController = useTextEditingController(
      text: existingClassroom?.description ?? '',
    );
    final startDate = useState<DateTime?>(existingClassroom?.startDate);
    final endDate = useState<DateTime?>(existingClassroom?.endDate);
    final isUpdating = useState(false);

    return BlocConsumer<CreateClassroomCubit, CreateClassroomState>(
      listener: (context, state) {
        if (state is CreateClassroomSuccessState) {
          Navigator.pop(context);
          parentCubit.getClassrooms();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Classroom_Created'.tr()),
              backgroundColor: Colors.green,
            ),
          );
        }
        if (state is CreateClassroomErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        final isSubmitting = isEdit
            ? isUpdating.value
            : state is CreateClassroomSubmittingState;

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              // Theme-aware sheet background.
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drag handle.
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      // Theme-aware handle color.
                      color: onSurface.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                // Title: Edit or New.
                Text(
                  isEdit ? 'Edit_Classroom_Title'.tr() : 'New_Classroom'.tr(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    // Theme-aware title color.
                    color: onSurface,
                  ),
                ),
                const SizedBox(height: 20),

                // Name field.
                FormLabelWidget('Name'.tr()),
                const SizedBox(height: 6),
                BootcampTextFieldWidget(
                  controller: nameController,
                  hint: 'Name_Hint'.tr(),
                ),
                const SizedBox(height: 16),

                // Description field.
                FormLabelWidget('Description_Batch'.tr()),
                const SizedBox(height: 6),
                BootcampTextFieldWidget(
                  controller: descriptionController,
                  hint: 'Description_Hint'.tr(),
                ),
                const SizedBox(height: 16),

                // Start + End date fields.
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FormLabelWidget('Start_Date'.tr()),
                          const SizedBox(height: 6),
                          DateFieldWidget(
                            value: startDate.value,
                            onChanged: (d) => startDate.value = d,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FormLabelWidget('End_Date'.tr()),
                          const SizedBox(height: 6),
                          DateFieldWidget(
                            value: endDate.value,
                            onChanged: (d) => endDate.value = d,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Cancel + Submit buttons.
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          // Theme-aware cancel button text.
                          foregroundColor: onSurface,
                          side: BorderSide(
                            color: onSurface.withValues(alpha: 0.3),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text('Cancel'.tr()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => _handleSubmit(
                                context,
                                isUpdating: isUpdating,
                                name: nameController.text,
                                description: descriptionController.text,
                                startDate: startDate.value,
                                endDate: endDate.value,
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0065D0),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(isEdit ? 'Save'.tr() : 'Create'.tr()),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleSubmit(
    BuildContext context, {
    required ValueNotifier<bool> isUpdating,
    required String name,
    required String description,
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {
    if (name.trim().isEmpty ||
        description.trim().isEmpty ||
        startDate == null ||
        endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please_Fill_All_Fields'.tr()),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (existingClassroom != null) {
      isUpdating.value = true;
      final updated = ClassroomEntity(
        id: existingClassroom!.id,
        name: name.trim(),
        description: description.trim(),
        startDate: startDate,
        endDate: endDate,
      );
      await parentCubit.updateClassroom(updated);
      isUpdating.value = false;
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Classroom_Updated'.tr()),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      context.read<CreateClassroomCubit>().submit(
        name: name.trim(),
        description: description.trim(),
        startDate: startDate,
        endDate: endDate,
      );
    }
  }
}
