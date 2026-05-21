import 'package:feedu/core/common/widgets/icon_container_widget.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/features/instructor_home/presentation/widgets/quick_actions_card_widget.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/presentation/widgets/post_alert_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/presentation/cubit/post_alert_cubit.dart';

class PostAlertFeatureWidget extends StatelessWidget {
  const PostAlertFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostAlertCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final cubit = context.read<PostAlertCubit>();
          return InkWell(
            onTap: () {
              /* showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                showDragHandle: true,

                builder: (modalContext) => BlocProvider.value(
                  value: cubit,
                  child: Container(
                    height: 110.sizeSW(),
                    color: Colors.white,
                    child: Center(child: PostAlertSheetWidget()),
                  ),
                ),
              ); */
            },
            child: QuickActionsCardWidget(
              title: 'Post Alert',
              subTitle: 'Send Warning',
              iconWidget: IconContainerWidget(
                backgroundColor: 'FFF7BE',
                iconColor: 'F6C607',
                icon: Icons.warning_amber_outlined,
              ),
            ),
          );
        },
      ),
    );
  }
}
