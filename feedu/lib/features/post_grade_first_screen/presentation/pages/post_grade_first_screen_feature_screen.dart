import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/custom_initial_circle_avatar_widget.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_cubit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class PostGradeFirstScreenFeatureScreen extends StatelessWidget {
  const PostGradeFirstScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<PostGradeFirstScreenCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Text("Post Grade", style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        children: [
          Gap(8),
          InkWell(
            onTap: () {
              context.push(Routes.postGradeSecondScreen);
            },
            child: Card(
              child: ListTile(
                //replace this with ListViewBuilder later and block Builder and read from the list 
                leading: CustomInitialCircleAvatarWidget(
                  initials: "N",
                  backgroundColor: Color(0xFFDCD9FF),
                  textColor: Color(0xFF6B4EFF),
                ),
                title: Text(
                  "Nora Al-Ghamdi",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                subtitle: Text(
                  "3 Ungraded Project",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                trailing: IconButton(
                  onPressed: () {
                    context.push(Routes.postGradeSecondScreen);
                  },
                  icon: Icon(Icons.arrow_forward_ios_rounded),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
