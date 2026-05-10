import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';

class InstructorSettingsFeatureScreen extends StatelessWidget {
  const InstructorSettingsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<InstructorSettingsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('InstructorSettings Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
