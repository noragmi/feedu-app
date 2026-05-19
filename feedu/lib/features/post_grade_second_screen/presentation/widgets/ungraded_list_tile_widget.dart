import 'package:feedu/core/common/widgets/small_filled_button_widget.dart';
import 'package:flutter/material.dart';

class UngradedListTileWidget extends StatelessWidget {
  const UngradedListTileWidget({
    super.key,
    required this.taskName,
    required this.category,
    required this.durationInDays,
    required this.onPressed,
  });
  final String taskName;
  final String category;
  final int durationInDays;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        //replace this with ListViewBuilder later and block Builder and read from the list
        title: Text(taskName, style: Theme.of(context).textTheme.titleLarge),
        subtitle: Row(
          children: [
            Text("$category ⏳", style: Theme.of(context).textTheme.bodyMedium),
            Text(
              "$durationInDays days ago",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        trailing: SmallFilledButtonWidget(
          onPressed: onPressed,
          buttonLabel: "Grade",
          isStudent: false,
        ),
      ),
    );
  }
}
