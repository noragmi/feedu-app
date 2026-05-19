import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_cubit.dart';

class PostGradeThirdScreenFeatureScreen extends StatelessWidget {
  const PostGradeThirdScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<PostGradeThirdScreenCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Column(
          children: [
            Text("Grade Task", style: TextStyle(color: Colors.white)),
            Text(
              "Nora Al-Ghamdi - Meet A Flora - Capstone 1",
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
