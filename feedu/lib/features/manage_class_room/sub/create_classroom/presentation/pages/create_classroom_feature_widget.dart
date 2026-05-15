import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class CreateClassroomFeatureWidget extends StatelessWidget {
  final ClassroomEntity? existingClassroom;
  const CreateClassroomFeatureWidget({super.key, this.existingClassroom});

  @override
  Widget build(BuildContext context) {
    final parentCubit = context.read<ManageClassRoomCubit>();

    return BlocProvider(
      create: (_) => GetIt.I.get<CreateClassroomCubit>(),
      child: _ClassroomForm(
        parentCubit: parentCubit,
        existingClassroom: existingClassroom,
      ),
    );
  }
}

class _ClassroomForm extends HookWidget {
  final ManageClassRoomCubit parentCubit;
  final ClassroomEntity? existingClassroom;
  const _ClassroomForm({required this.parentCubit, this.existingClassroom});

  @override
  Widget build(BuildContext context) {
    final isEdit = existingClassroom != null;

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
            const SnackBar(
              content: Text('Classroom created!'),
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
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  isEdit ? 'Edit Classroom' : 'New Classroom',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                const _FormLabel('Name'),
                const SizedBox(height: 6),
                _BootcampTextField(
                  controller: nameController,
                  hint: 'e.g., Flutter Bootcamp',
                ),
                const SizedBox(height: 16),

                const _FormLabel('Description / Batch'),
                const SizedBox(height: 6),
                _BootcampTextField(
                  controller: descriptionController,
                  hint: 'e.g., Batch 7',
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FormLabel('Start Date'),
                          const SizedBox(height: 6),
                          _DateField(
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
                          const _FormLabel('End Date'),
                          const SizedBox(height: 6),
                          _DateField(
                            value: endDate.value,
                            onChanged: (d) => endDate.value = d,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Cancel'),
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
                            : Text(isEdit ? 'Save' : 'Create'),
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
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (existingClassroom != null) {
      // Update mode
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
          const SnackBar(
            content: Text('Classroom updated!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      // Create mode
      context.read<CreateClassroomCubit>().submit(
        name: name.trim(),
        description: description.trim(),
        startDate: startDate,
        endDate: endDate,
      );
    }
  }
}

class _FormLabel extends StatelessWidget {
  final String text;
  const _FormLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }
}

class _BootcampTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  const _BootcampTextField({required this.hint, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0065D0), width: 1.5),
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  const _DateField({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
        );
        if (picked != null) {
          onChanged(picked);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today, size: 16, color: Colors.grey.shade600),
            const SizedBox(width: 8),
            Text(
              value != null
                  ? '${value!.day}/${value!.month}/${value!.year}'
                  : 'Pick',
              style: TextStyle(
                color: value != null ? Colors.black : Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
