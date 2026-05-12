import 'package:feedu/core/common/widgets/custom_label_widget.dart';
import 'package:feedu/core/common/widgets/small_edit_button_widget.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class GradedListTileWidget extends StatelessWidget {
  const GradedListTileWidget({
    super.key,
    required this.taskName,
    required this.grade,
    required this.category,
    required this.onPressed,
  });
  final String taskName;
  final int grade;
  final String category;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        //replace this with ListViewBuilder later and block Builder and read from the list
        title: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Expanded(
              child: Text(
                taskName,
                style: Theme.of(context).textTheme.titleLarge,
                overflow: .ellipsis,
              ),
            ),
            Gap(0.6.sizeSW()),
            Text(
              grade.toString(),
              style: TextStyle(color: Color(0xFF2E7D32), fontWeight: .bold),
            ),
          ],
        ),
        subtitle: Text(
          category,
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
            SmallEditButtonWidget(onPressed: onPressed),
          ],
        ),
      ),
    );
  }
}
