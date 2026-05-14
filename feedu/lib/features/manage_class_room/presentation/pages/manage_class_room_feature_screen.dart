import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/classroom_card_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/manage_class_room_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/pages/create_classroom_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManageClassRoomFeatureScreen extends StatelessWidget {
  const ManageClassRoomFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = context.read<ManageClassRoomCubit>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: const ManageClassRoomAppBarWidget(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openCreateClassroomSheet(context),
        backgroundColor: const Color(0xFF0065D0),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _FilterPill(label: 'Inactive', isSelected: false),
                const SizedBox(width: 8),
                _FilterPill(label: 'Active', isSelected: false),
                const SizedBox(width: 8),
                _FilterPill(label: 'All', isSelected: true),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
              children: const [
                ClassroomCardWidget(
                  title: 'Flutter Bootcamp',
                  batchInfo: 'Batch 7 • Jan–May 2026 • 17 weeks',
                  studentsLabel: 'students enrolled 12',
                  isActive: true,
                  inviteCode: 'TW-F7K2',
                  joinRequests: [
                    JoinRequestData(name: 'Layla Al-Harbi', initials: 'LA'),
                    JoinRequestData(name: 'Wael Al-Zahrani', initials: 'WA'),
                  ],
                ),
                SizedBox(height: 12),
                ClassroomCardWidget(
                  title: 'Flutter Bootcamp',
                  batchInfo: 'Batch 6 • Sep–Jan 2026 • 17 weeks',
                  studentsLabel: 'students • Completed 14',
                  isActive: false,
                ),
                SizedBox(height: 12),
                ClassroomCardWidget(
                  title: 'Flutter Bootcamp',
                  batchInfo: 'Batch 5 • May–Sep 2025 • 17 weeks',
                  studentsLabel: 'students • Completed 11',
                  isActive: false,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'Showing 3 of 7 classrooms',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  void _openCreateClassroomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const CreateClassroomFeatureWidget(),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _FilterPill({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
