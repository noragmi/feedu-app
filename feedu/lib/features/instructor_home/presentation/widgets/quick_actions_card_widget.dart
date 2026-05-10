import 'package:feedu/core/common/widgets/icon_container_widget.dart';
import 'package:flutter/material.dart';

class QuickActionsCardWidget extends StatelessWidget {
  const QuickActionsCardWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.iconWidget,
  });
  final String title;
  final String subTitle;
  final IconContainerWidget iconWidget;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: 160,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              iconWidget,
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              Text(subTitle, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
