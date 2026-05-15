import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_state.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/classrooms_list_view_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/empty_classrooms_widget.dart';
import 'package:feedu/features/manage_class_room/presentation/widgets/error_classrooms_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManageClassRoomBodyWidget extends StatelessWidget {
  const ManageClassRoomBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManageClassRoomCubit, ManageClassRoomState>(
      builder: (context, state) {
        if (state is ManageClassRoomLoadingState ||
            state is ManageClassRoomInitialState) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ManageClassRoomErrorState) {
          return ErrorClassroomsWidget(message: state.message);
        }
        if (state is ManageClassRoomSuccessState) {
          if (state.classrooms.isEmpty) {
            return const EmptyClassroomsWidget();
          }
          return ClassroomsListViewWidget(classrooms: state.classrooms);
        }
        return const SizedBox.shrink();
      },
    );
  }
}
