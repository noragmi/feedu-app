import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/manage_class_room_app_bar_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/manage_class_room_body_widget.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/pages/create_classroom_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class ManageClassRoomFeatureScreen extends StatelessWidget {
  const ManageClassRoomFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: BlocProvider(
        create: (_) => GetIt.I.get<ManageClassRoomCubit>()..getClassrooms(),
        child: Scaffold(
          // Theme-aware background (light grey in light, dark in dark).
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
              label: Text(
                'New'.tr(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          body: const ManageClassRoomBodyWidget(),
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
