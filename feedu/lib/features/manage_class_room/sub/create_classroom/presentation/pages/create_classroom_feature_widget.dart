import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_cubit.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/widgets/classroom_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class CreateClassroomFeatureWidget extends StatelessWidget {
  final ClassroomEntity? existingClassroom;

  const CreateClassroomFeatureWidget({super.key, this.existingClassroom});

  @override
  Widget build(BuildContext context) {
    final parentCubit = context.read<ManageClassRoomCubit>();

    return BlocProvider(
      create: (_) => GetIt.I.get<CreateClassroomCubit>(),
      child: ClassroomFormWidget(
        parentCubit: parentCubit,
        existingClassroom: existingClassroom,
      ),
    );
  }
}
