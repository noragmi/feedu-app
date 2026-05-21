import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/enums/classroom_filter.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/classroom_card_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/filter_pill_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/pages/create_classroom_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ClassroomsListViewWidget extends HookWidget {
  final List<ClassroomEntity> classrooms;
  const ClassroomsListViewWidget({super.key, required this.classrooms});

  @override
  Widget build(BuildContext context) {
    final filter = useState(ClassroomFilter.all);

    // Theme-aware secondary text color.
    final secondaryText = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.6);

    final filtered = classrooms.where((c) {
      switch (filter.value) {
        case ClassroomFilter.all:
          return true;
        case ClassroomFilter.active:
          return c.isActive;
        case ClassroomFilter.inactive:
          return !c.isActive;
      }
    }).toList();

    return Column(
      children: [
        // Filter pills row.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FilterPillWidget(
                label: 'Inactive'.tr(),
                isSelected: filter.value == ClassroomFilter.inactive,
                onTap: () => filter.value = ClassroomFilter.inactive,
              ),
              const SizedBox(width: 8),
              FilterPillWidget(
                label: 'Active'.tr(),
                isSelected: filter.value == ClassroomFilter.active,
                onTap: () => filter.value = ClassroomFilter.active,
              ),
              const SizedBox(width: 8),
              FilterPillWidget(
                label: 'All'.tr(),
                isSelected: filter.value == ClassroomFilter.all,
                onTap: () => filter.value = ClassroomFilter.all,
              ),
            ],
          ),
        ),

        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Text(
                    'No_Classrooms_Match'.tr(),
                    // Theme-aware empty text color.
                    style: TextStyle(color: secondaryText, fontSize: 14),
                  ),
                )
              : SlidableAutoCloseBehavior(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final c = filtered[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Slidable(
                          key: ValueKey(c.id),
                          endActionPane: ActionPane(
                            motion: const BehindMotion(),
                            extentRatio: 0.5,
                            children: [
                              SlidableAction(
                                onPressed: (_) =>
                                    _openEditClassroomSheet(context, c),
                                backgroundColor: const Color(0xFF10B981),
                                foregroundColor: Colors.white,
                                icon: Icons.edit,
                                label: 'Edit'.tr(),
                              ),
                              SlidableAction(
                                onPressed: (_) => _confirmDelete(context, c),
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Delete'.tr(),
                              ),
                            ],
                          ),
                          child: GestureDetector(
                            onTap: () => _openEditClassroomSheet(context, c),

// here the card of the bootcamp
                      
                            child: ClassroomCardWidget(
                              title: c.name,
                              batchInfo: _formatBatchInfo(c),
                              studentsLabel: c.isActive
                                  ? 'Students_Enrolled'.tr()
                                  : '${'Students_Enrolled'.tr()} • ${'Completed'.tr()}',
                              isActive: c.isActive, 
                              classroomId: c.id,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            'Showing_Classrooms'.tr(
              namedArgs: {
                'count': filtered.length.toString(),
                'total': classrooms.length.toString(),
              },
            ),
            // Theme-aware footer text color.
            style: TextStyle(color: secondaryText, fontSize: 13),
          ),
        ),
      ],
    );
  }

  void _openEditClassroomSheet(
    BuildContext context,
    ClassroomEntity classroom,
  ) {
    final parentCubit = context.read<ManageClassRoomCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider.value(
        value: parentCubit,
        child: CreateClassroomFeatureWidget(existingClassroom: classroom),
      ),
    );
  }

  void _confirmDelete(BuildContext context, ClassroomEntity classroom) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Delete_Classroom'.tr()),
        content: Text(
          'Delete_Classroom_Confirmation'.tr(
            namedArgs: {'name': classroom.name},
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ManageClassRoomCubit>().deleteClassroom(
                classroom.id,
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Delete'.tr()),
          ),
        ],
      ),
    );
  }

  String _formatBatchInfo(ClassroomEntity c) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final start = months[c.startDate.month - 1];
    final end = months[c.endDate.month - 1];
    final year = c.endDate.year;
    return '${c.description} • $start–$end $year • ${c.durationWeeks} ${'Weeks'.tr()}';
  }
}
