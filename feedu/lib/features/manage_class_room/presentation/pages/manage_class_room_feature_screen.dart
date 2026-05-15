import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_state.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/classroom_card_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/manage_class_room_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/pages/create_classroom_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get_it/get_it.dart';

enum ClassroomFilter { all, active, inactive }

class ManageClassRoomFeatureScreen extends StatelessWidget {
  const ManageClassRoomFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: BlocProvider(
        create: (_) => GetIt.I.get<ManageClassRoomCubit>()..getClassrooms(),
        child: Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          appBar: CustomAppBarWidget(
            isStudent: false,
            canNavigateBack: true,
            content: const ManageClassRoomAppBarWidget(),
          ),
          floatingActionButton: Builder(
            builder: (context) => FloatingActionButton.extended(
              onPressed: () => _openCreateClassroomSheet(context),
              backgroundColor: const Color(0xFF0065D0),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text(
                'New',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          body: const _ManageClassRoomBody(),
        ),
      ),
    );
  }

  void _openCreateClassroomSheet(BuildContext context) {
    final parentCubit = context.read<ManageClassRoomCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider.value(
        value: parentCubit,
        child: const CreateClassroomFeatureWidget(),
      ),
    );
  }
}

class _ManageClassRoomBody extends StatelessWidget {
  const _ManageClassRoomBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManageClassRoomCubit, ManageClassRoomState>(
      builder: (context, state) {
        if (state is ManageClassRoomLoadingState ||
            state is ManageClassRoomInitialState) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ManageClassRoomErrorState) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Colors.red.shade400,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          );
        }
        if (state is ManageClassRoomSuccessState) {
          if (state.classrooms.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school_outlined,
                      size: 48,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No classrooms yet',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap "New" to create your first one',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return _ClassroomsListView(classrooms: state.classrooms);
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _ClassroomsListView extends HookWidget {
  final List<ClassroomEntity> classrooms;
  const _ClassroomsListView({required this.classrooms});

  @override
  Widget build(BuildContext context) {
    final filter = useState(ClassroomFilter.all);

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
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _FilterPill(
                label: 'Inactive',
                isSelected: filter.value == ClassroomFilter.inactive,
                onTap: () => filter.value = ClassroomFilter.inactive,
              ),
              const SizedBox(width: 8),
              _FilterPill(
                label: 'Active',
                isSelected: filter.value == ClassroomFilter.active,
                onTap: () => filter.value = ClassroomFilter.active,
              ),
              const SizedBox(width: 8),
              _FilterPill(
                label: 'All',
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
                    'No classrooms match this filter',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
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
                                label: 'Edit',
                              ),
                              SlidableAction(
                                onPressed: (_) => _confirmDelete(context, c),
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Delete',
                              ),
                            ],
                          ),
                          child: GestureDetector(
                            onTap: () => _openEditClassroomSheet(context, c),
                            child: ClassroomCardWidget(
                              title: c.name,
                              batchInfo: _formatBatchInfo(c),
                              studentsLabel: c.isActive
                                  ? 'students enrolled'
                                  : 'students • Completed',
                              isActive: c.isActive,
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
            'Showing ${filtered.length} of ${classrooms.length} classrooms',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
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
        title: const Text('Delete Classroom'),
        content: Text('Are you sure you want to delete "${classroom.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ManageClassRoomCubit>().deleteClassroom(
                classroom.id,
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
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
    return '${c.description} • $start–$end $year • ${c.durationWeeks} weeks';
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.grey.shade700,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
