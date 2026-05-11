import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/custom_label_widget.dart';
import 'package:feedu/core/common/widgets/small_edit_button_widget.dart';
import 'package:feedu/core/common/widgets/small_filled_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_cubit.dart';

class PostGradeSecondScreenFeatureScreen extends StatelessWidget {
  const PostGradeSecondScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<PostGradeSecondScreenCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: true,
        content: Text("Nora Al-Ghamdi", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 8,
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            children: [
              //In case there where no submissions(empty submissions list)

              /*  Center(
                child: Text("There are no submissions to grade!"),
              ),
                */
              //replace this with Nora's empty data custom widget
              // in case there was at least one submission for the student
              Text(
                "Awaiting grade submissions",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              //check the condition if the list of submissions had zero un-graded display small empty data widget
              /* Text(
                "There are no un-graded submissions",
              ), */
              //replace this with Nora's empty data custom widget
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(12),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: ListView(
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      Card(
                        child: ListTile(
                          //replace this with ListViewBuilder later and block Builder and read from the list
                          title: Text(
                            "Meet A Flora ",
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          subtitle: Row(
                            children: [
                              Text(
                                "Capstone 1 ⏳",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                "2 days ago",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                          trailing: SmallFilledButtonWidget(
                            onPressed: () {},
                            buttonLabel: "Grade",
                            isStudent: false,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                "Graded submissions",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              //check the condition if the list of submissions had zero graded display small empty data widget
              //replace this with Nora's empty data custom widget
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(12),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: ListView(
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      Card(
                        child: ListTile(
                          //replace this with ListViewBuilder later and block Builder and read from the list
                          title: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                "Meet A Flora",
                                style: Theme.of(context).textTheme.titleLarge,
                                overflow: .ellipsis,
                              ),
                              Text(
                                "95",
                                style: TextStyle(
                                  color: Color(0xFF2E7D32),
                                  fontWeight: .bold,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(
                            "Capstone 1",
                            overflow: .ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          trailing: Row(
                            spacing: 8,
                            mainAxisSize: .min,
                            children: [
                              CustomLabelWidget(
                                text: "Graded",
                                backgroundColor: Color(0xFFE8F5E9),
                                textColor: Color(0xFF2E7D32),
                              ),
                              SmallEditButtonWidget(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
