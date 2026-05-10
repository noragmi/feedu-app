import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard/presentation/cubit/instructor_dashboard_cubit.dart';

class InstructorDashboardFeatureScreen extends StatelessWidget {
  const InstructorDashboardFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<InstructorDashboardCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('InstructorDashboard Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
